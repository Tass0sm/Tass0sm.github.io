(define-module (publications)
  #:export (publications))

;; Publications shown on the About page, grouped by category in the same order
;; as the CV. Each entry is an alist; `video', `image', `note' and `links' are
;; optional. A `video' is shown as a muted looping clip and takes precedence over
;; an `image'; entries with neither get a placeholder thumbnail.
(define publications
  '(("Conference & Journal Papers"
     ((title   . "When Interaction Changes Controllability: Physics-informed Goal-Conditioned Reinforcement Learning for Manipulation")
      (authors . ("V. Giammarino" "A. Manganaris" "A.H. Qureshi"))
      (venue   . "International Conference on Learning Representations (ICLR), 2027")
      (video   . "images/publications/gcrl.mp4")
      (links   . (("arXiv" . "https://arxiv.org/abs/2605.30503"))))
     ((title   . "Graph-of-Constraints Model Predictive Control for Reactive Multi-agent Task and Motion Planning")
      (authors . ("A. Manganaris" "J. Lu" "A.H. Qureshi" "S. Jagannathan"))
      (venue   . "IEEE International Conference on Robotics and Automation (ICRA), 2026")
      (video   . "images/publications/goc-mpc.mp4")
      (links   . (("arXiv" . "https://arxiv.org/abs/2603.18400")
                 ("Project" . "https://sites.google.com/view/goc-mpc/home"))))
     ((title   . "Formal Methods in Robot Policy Learning and Verification: A Survey on Current Techniques and Future Directions")
      (authors . ("A. Manganaris" "V. Giammarino" "A.H. Qureshi" "S. Jagannathan"))
      (venue   . "Transactions on Machine Learning Research (TMLR), 2025")
      (links   . (("arXiv" . "https://arxiv.org/abs/2602.06971"))))
     ((title   . "Automaton Constrained Q-Learning")
      (authors . ("A. Manganaris" "V. Giammarino" "A.H. Qureshi"))
      (venue   . "Conference on Neural Information Processing Systems (NeurIPS), 2025")
      (video   . "images/publications/acql.mp4")
      (links   . (("arXiv" . "https://arxiv.org/abs/2510.05061")))))

    ("Under Review"
     ((title   . "Neural Time Routing for Reactive Multi-Agent Task and Motion Planning")
      (authors . ("A. Manganaris" "S. Singh" "A. Zucek" "A.H. Qureshi"))
      (venue   . "Under review at Robotics: Science and Systems (RSS), 2027")
      (video   . "images/publications/neural-time-routing.mp4"))
     ((title   . "Composing Learned Robot Behaviors with Temporal Logic at Runtime")
      (authors . ("M. Zoellner" "A. Manganaris" "A.H. Qureshi" "R. Paleja"))
      (venue   . "Under review at IEEE International Conference on Robotics and Automation (ICRA), 2027")
      (video   . "images/publications/composing-behaviors.mp4")
      (links   . (("arXiv" . "https://arxiv.org/abs/2608.13678")
                 ("Project" . "https://anonymous-hint2.github.io/")))))

    ("Workshop Papers"
     ((title   . "Riemannian Splat Regression Models for Learning Time Fields on Arbitrary Riemannian Manifolds")
      (authors . ("A. Manganaris" "R. Banerjee" "G. Prabhakaran" "A.H. Qureshi"))
      (venue   . "IROS 2026 Workshop on Geometric-Aware Representations in Robotics")
      (image   . "images/publications/rsrm.jpg")
      (note    . "Spotlight")
      (links   . (("arXiv" . "https://arxiv.org/abs/2609.36561")))))))

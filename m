Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CDA606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j0qVKSdd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VL44FBewu+5vw/X5PvE0/wENHx9xHhx+CwYmda1jCOk=; b=j0qVKSddiFZv631yjpVcyYEPBG
	nSXx0bwG9IYPVI1qBsAFZ4E7kg2hlQ7Tyw+MhnfR6QV5IryZEMGT7LgjOIMQ7x7DdZvAIlmuiyKYg
	8X4jLqynE4lKLr25LbYvbs4a4IhQso0jp+JKW0Av812AHng2TP5stxr2Z756DfWEQ3KJ6T1EnF0Qu
	lJR515zEH4JhtIEsiAHA9oYFpeczQxLdYnmN8NaIEPfomIEsH6MDELXUiiZkAN3ALvZQ8m/TICtEg
	LJSEZ5qg1qpAC8OrsbtR8EVjtzpH1Jq4267A0ity2Sd4XSh3pdfSeGJ+ZJYri9tEnSMZSnqVnZ1Lc
	bqSd+3nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtg-00000004Xp2-3tyy;
	Sat, 19 Dec 2026 09:38:36 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtb-00000004XlE-33Xz
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:33 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so13806085e9.1
        for <linux-amlogic@lists.infradead.org>; Sat, 19 Dec 2026 01:38:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673110; x=1798277910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8v6H+lmJER7X7wBXX23u1Ahmri/p17AHL2BWdmu3i08=;
        b=xHLKTg/Ra/geJJ1QGgTPyNQ9DlAYzmjx/Zl/ikrZ5ux37JVL3LWmFCUxBdNS9qGAMK
         55OyOdR2zEzqI0754uqTdwS2o3lhDI49uMEVFCoKWjqPPsaaTD4ZnC09DquI9Az//yDD
         J4LX5wByE3qLrSIZczOJKI3dUGD889HhFXZ1mk51okeVglt6Q5dRYSSa1oj5ecx2Upc+
         wuGgfHWGvGMTUXIWE38BrZvwzmN2mKFz+HEowQ972YFhzyr5M23aXqvzqsFffhyibtwA
         sk0e3TLvAUiwCpgRFQbBfodOeJWUrS1bQrRRpdCxmhkcZGFmehVaCcfuJR5dUKb/CSRZ
         lvTw==
X-Forwarded-Encrypted: i=1; AL+hErHvM0XLeRPSk6oUMUWFaGQ35nvuP6UClB6CIrNPzbjRAGtxQw3eO41B/40j+SFcDU3N/nYqVZoRBeltxVfT@lists.infradead.org
X-Gm-Message-State: AB4q+uGAkIAMYKMAJv5kYrAwwAUq6W5DfTrfVInbsAl5YiEq4ljkiGW0
	pIhiGECL2yZ/iCJCtcoxNghBElmxxQUbB2KUi8L0PRJK8mC4E2XzmQxw
X-Gm-Gg: AZFdTZdtFMP3RVqoysAg684hCFYV2zQcPmimxKN7wte/FMIEMOp96ouhbpXF7SwQaJP
	OMfWyhxGZgaJtG9D4/HTz00uoe9UC7DvLdN1HEQycqqye+kjYWTwZItc6hCkXTndnw9dtXj1qUR
	lFqJ4WKsvqeMY3YQlO4L5EWCG3QasxTv07xgPam8vIAUnVVz6ahliZre6wUaRzPc4lzSCtx3XFC
	yS6j0DW0YqqZVuLO7lDktBkW73ZZr1CE7HBlQ2MwMBtvQArDQ4YTuyvf13Fzf0/WFganv1Kt220
	0nuOpRl9JecYdx5Y6T5iTB9oWl3Fy1dkXs6Zy5L9k9yMbpL39O66p1qYWuQdUQDOXCAyBCZ32mI
	UdIs3107HEYCyiOryFxyEUG7xCARj2aL44SCM+9R4SnlfZM08kBd+2tbopZ/LE9eyoBv3dpfcw+
	9YsFwvXs/fhtMWP6byK8evR1xsKpKk2sJX3tE4LqjS4ZIKKvcUMjMgiB9cPhDBgdNFD1BomZHkS
	xRgNE+XN/W4KunvRb3RX3QZwSd2ueFDC8xH/dHavWOeBjjUQ8q6YMQTWC6EtTrHJaSeBb9UyBO3
	Wzdk+8oGq+jAZ2lqIqJc/tWx2ubgQ7WjNj24VzOcsKYRb6SPdYE1gL2z2ZZ9I0MrVpFib9IPw3g
	Gxaa3dId9abpwAklWEBDt92Z4Co7eR0cwWn38Rl208scy5qc=
X-Received: by 2002:a05:600c:4f16:b0:4bd:8751:8a4b with SMTP id 5b1f17b1804b1-4bdb256a457mr17272525e9.22.1797673109800;
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:29 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH v2 1/3] dt-bindings: soc: amlogic: clk-measure: add the bus clock
Date: Sat, 19 Dec 2026 09:38:25 +0000
Message-ID: <20261219093827.1038690-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013831_769177_953F1946 
X-CRM114-Status: UNSURE (   9.75  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On several Amlogic SoCs, the clock measurer registers sit behind a bus
clock gate. The binding has no clocks property, so the gate cannot be
described, and it is turned off at the end of boot as an unused clock.
After that, every measured clock reads 0 Hz.

The T7 measurer does not work without it, so require the clock there,
and allow it on the other SoCs.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
index 16893f427532..fc5dc5314e65 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
@@ -36,10 +36,24 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: bus clock of the measurer registers
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,t7-clk-measure
+    then:
+      required:
+        - clocks
+
 unevaluatedProperties: false
 
 examples:
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

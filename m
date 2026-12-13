Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F5060A2636
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AePwpj2y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Jf2I3clvtd0vjtInRPFPLS6QRkxQ+qn8WqeEf0f2hc=; b=AePwpj2ySeDC9WowkphutWW3/j
	scvqlGSpaAuc8Fz8vddI1DT0ylsIo32RZReY7458tye+ay73OfR98W0ZBQMXwZNYjlMGcm7RXxJDt
	jtTzehTPKT8v290HUgkI7gG0tQPb0yaUPyODSSptl7g/MvC65TezF/kTNjc3+vHdyxA8Ox+/p9R3I
	cx3gNfZb2ty7wEb0kQWaRPgicddYu8PDy4QBtb0merT9ujHtzCnhmtx6mMAicnGTPouKp/V98nahK
	+jLyFx9W93OVTkms41xUf01MDhPJ/uRI6yAqzPO6g4DHrdUHuXUPfrk5wIcD+rS6N0PKvx2YnFR0l
	lzq3KEeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRf-00000004VXe-2KTC;
	Sun, 13 Dec 2026 10:04:43 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRS-00000004VC4-39Ni
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:32 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354045e9.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156269; x=1797761069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld2EVjszuDjAL0CXULv2izihqkE2nbLNmLBM9QPIIgM=;
        b=XMd175E0MehIpZD3jJudlhD8yfX5qZKfOQa5DHn/X8chCWX7AkkMR10Hi3sKBPvLg0
         sPf6rmUqblbdpBZ5adandBG7M23311FguFP5gpBnZsJhSNqtwg9UudkKio4uKnrja5n+
         WQcan3ajxWOIkRCaF6neuuPRhIwdeEDg+ZsFwT0DPXzr0taJGXzkLpLqwIRqOBi/BXo+
         /zd1t5dNV3vyE89UhfJkUZhUwlS5ZcBZLjTnWwC9WPPCRJiXjuV0Uaa1zOYZMTexGBkd
         8E3xXV31vnxbYCfCIOuZrmyH1tovCFCi8Kp2Tm9y/0wFgl5wV7GpCx1abTd2SOTyDi0R
         Omzw==
X-Forwarded-Encrypted: i=1; AL+hErEa3/w9OHS6riMhtITT5Qgj8LwcdKNvq7pTvvAQ1VbSMUuc5QfZOn+LTFXXQDfyt3lo8+OTxz07PXxBfFLe@lists.infradead.org
X-Gm-Message-State: APuU4Z8VdOPUERl55R8FqqrfIMSGf8oqpH4guhxGrdcTjT+M0EB/VrIp
	cu9+2cc3xjiMsY5DUsF761jPUZ2tPt9xcOL9Ooct3J7pq1IviG1h/H8+
X-Gm-Gg: AZFdTZfeF6rTQslq4UKXrxTC16mgY6BJgtHkMGYKFpjOup956CFis2QM47JwTHyoX8l
	Db9Ke2JK/ZJOm2tXOYFqw9qejhoXqMqlXS7CTl6D5XJ5X67gdW6M+b13qlna7cUCu+GKGIiZVQ3
	tv0BlpqKAbHurJ1NxbmC4FROjudQE/Z2RYsohKAjeIuC+LxwU2B2Kf8L1GeWY47k1MdffzK4xTf
	m7ZI3yyoizOdoLGNaL/THehpFTvrDrrJzKlS1Dw7Tde36Klqjq5mRP3vy5vPIECoNuploM3mQVa
	xzViH5YXEe/X+HQ2GBFiSn8poMU/MNU5J92pW455jz71TKrArA9xF0saeO5tQfPYUGPx7wpn81b
	izTx1H0E54H5K1FyNy1Tq3ebldXQmq1NOwhydAtN0rZZnr8AhLCYFpJx0CZYm6IxLjCfp4KPiwP
	KFVuvFyRmheCe1omZrPTZdbd2mGwTp5+nPqIc4Q73VJrz4jFOHvzodkxZS4s6SD/DOBMMvFrmvv
	OfwCbSJcHD2z29ym+pbJ6+NS5Cvi6YnN5xSJRH/ClJQTfq6gnrd6dZJhf31W3/cS/jxxvf0eCFw
	gTSITZv3g5XJA8FCT/BznkCas+362ScnJItZ9ZHQqubYrSGEVHNmtTr+RAKbJmwtcUycJUGEGkg
	82acfAW7CoD4YxQor/342TSEh
X-Received: by 2002:a05:600c:8887:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bc39e5d217mr28081225e9.5.1797156268790;
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:28 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 03/22] dt-bindings: power: amlogic,meson-sec-pwrc: add the T7 power controller phandle
Date: Sun, 13 Dec 2026 10:04:02 +0000
Message-ID: <20261213100421.907799-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020430_807549_7422D02A 
X-CRM114-Status: GOOD (  10.88  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, the secure firmware switches the power domains on and off,
but it does not touch the memory power-down bits of the domains. These
bits are in the power controller registers. While they stay set, the
memories of the HDMI transmitter are off, and the transmitter does not
work even with its power domain on.

Add an optional phandle to the power controller, so that the power
domain driver can switch these bits. Only the T7 accepts it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/power/amlogic,meson-sec-pwrc.yaml | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
index e608a0c75961..a28455910532 100644
--- a/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
+++ b/Documentation/devicetree/bindings/power/amlogic,meson-sec-pwrc.yaml
@@ -32,10 +32,28 @@ properties:
   "#power-domain-cells":
     const: 1
 
+  amlogic,pwrctrl:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Power controller registers that hold the memory power-down bits of
+      the domains. The secure firmware switches the domains, but leaves
+      these bits to the kernel.
+
 required:
   - compatible
   - "#power-domain-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: amlogic,t7-pwrc
+    then:
+      properties:
+        amlogic,pwrctrl: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

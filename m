Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACA2606A6A0
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 07:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t95WZdXS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QiLnuVos
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+eLAdQKsBfRL3LxHxghnj1e/ov4PPd7lcytI9+oUmlk=; b=t95WZdXSIPMxC5R40q/XCa0qYj
	M6dYy3yF8GgGvUk9kM66UV2J5SWRPLNsB2gRmlS1jM2TR1zz9taZ5kbyKUPITdXsSbVYN8XLaL+3C
	GviuGjayMMs/0TLDzeXyQzjPRqiffxJJ/HGnDzo/s+Lf+4UMJYsGGjPOx5aBEzqkQLxBfvOyBUOPQ
	ymq+ph5kqsIqf9Ycf1XllJ1nTB1YRfnfWglV6TMbPkWBavXXcuYyMBJelkqkyEuJ1P2cdjM8ETjsB
	MlhTyfzl/Ha/yDXq2k/5tiNCeQu52pJHolZStfqrYEM6uIHW5tbiUKN3qHZv7JXFCyU6dhMB43TYS
	0WEfOKGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSN-0000000HacK-0L64;
	Fri, 11 Dec 2026 07:54:19 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvSJ-0000000HaZY-1o3J
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 07:54:17 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so3495025e9.3
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 23:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796975654; x=1797580454; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=QiLnuVosNTcaWJkVcwoFm6g7Dv2rMTjHS/zdIf/L+uOKbPNrCm06IgUgOx6OI9+JpL
         7wlReRczm9lscDEJsqCOMOtbA44uPWbfY2gFIC7feKm0o5vvsx88XWstUkeAFVwpaWxB
         akqyYmgKu0lUBr06qYBiX9crckbxycEMYXohDqFSZbFLm7mo5AHc7zDgHl5vq7cMacbI
         Rf48y/7bIJokQ5HULwzUp7VASMey0S/7tQLVHc8+IOnDMhpMwxEc57bR+l+gehCUq6v3
         pBw4zP/ySn2BE+XDq3Q84dk+PhiuYPOWe1yv6iEE1kcCmrJJpjPQnvlg+4O2mrlSHvCh
         GGvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975654; x=1797580454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=otA7O4KSWaqublLJ2O56DXoTMJ6D97Fw/oX10+sNTSMIxKB5/VCtGQmlHz1i3CGHbo
         F4epPawdRPXNX5XtPGkuZUuTB2UK9CBSItZPxtRpV7ZaosYMAlTx1ThfS9hBEB/rzBZl
         AiwhNN1uBfsn8WF896EBWK5M8CsZ9GxR4+Meo9TVv7qsjJpoCA2WzWiXiTcMxiicryz2
         /tUnajqGQabMLi2MSRexfxsV4sJhrP1JQoUhrPmmaWJP6GCXxBBwQZX2cKUr2Bvnki4K
         IBKy/uN8vgt3KFjldmeRWXLUegt2ClqKTnu7sYf2vvq4WRNQkYj+oFsxaYhE3n/2tyNF
         Ad8Q==
X-Forwarded-Encrypted: i=1; AL+hErEJb5zpkI9QG4Cvgd1XN3cVPkY8ymjMObr8NctHBns6Ht6QiwB84ZlRg1nfg+AbxIExdUExse4e/y1CarPQ@lists.infradead.org
X-Gm-Message-State: APuU4Z9Hv7zMmY/E5Hfsv6nCXaFH9Nwg1wfmM497EaO0+9U+yDLysFJl
	HUzO4gD5Ukb65EhN5xf1fJyvl09YeUxDuzY1A9P/+ZxXDVna6jDxLRmCJntiSzN5npY=
X-Gm-Gg: AZFdTZcU07EaW85ztnozUym+0jT+l0w6ohUyAHeZd0H4EgkK6UIyo5V16B3VBlTP8xz
	ntzFbrgY77Ae1VD68rRuJl3qo/HGPxfYjrTVe3Ak8qDb3vrK7eWYzKC7bcQKwwT+Iv2RC1xn1Q/
	K59OP1M433sw8cL3tSwWVYoHzUD72vzICT9HohV4KUjeJmeQtldEt0CpSWa2qxfGYnoEDBJy96J
	BB2181HAy+/tDXGnkYh0HjsiGVjxu4Hc54SGJEFEky80GXIasKDegL32pQuDOPdX/tnuxxDuSQ1
	keqMMpmGM72kIpVWkiprOyOuF57UmuEfZ5zr3894gC24c1B+Bm8MeycBqrucpS4gBA0iziIoDSC
	S+XKXsGWqSs0M5Q+H03KKV3Vrh/SrT4XaFzU5iZQchesnzdPN79L8oNEwlFBurDbToF5fRSOWk6
	MsVq/pQQFd2kvG2Ebyt/gI1YkV8oBiNqM/FE8dED6jz0PfDr9KdOTliNnnXcEgLaNPUJtsjJYNP
	W3yI0jMOpZjDMw8+quGQU+jI3LCe54fSYMV5CI5IEcU0phO1wxd8n4PuBcPD+2rVfRzgXMsYF65
	vTqr1c5urbAsQqjB8tFrMVbvLbciNN3GnA/+rwB+QB7gzBDvJ96yRhUZUu6wtB4vFQ1AhBpRVd6
	fNbY+5blu9KL+5A6YmEoz/eVYHi6YqNk=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr27643775e9.28.1796975653725;
        Thu, 10 Dec 2026 23:54:13 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0df60sm19566785e9.0.2026.12.10.23.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:54:13 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Fri, 11 Dec 2026 08:54:03 +0100
Subject: [PATCH v3 1/4] arm64: dts: amlogic: s7: add the SCMI firmware node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-upstream-s7-clk-dt-v3-1-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_235415_480586_CEA61C2D 
X-CRM114-Status: GOOD (  11.14  )
X-Spam-Score: -2.1 (--)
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

The firmware of the Amlogic S7 SoC family exposes the clocks it owns
over SCMI. Add the SCMI node, its shared memory and a header with the
SCMI clock IDs.

Acked-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 +++++++++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 29 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
new file mode 100644
index 000000000000..1e3c8e7c5530
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 BayLibre, SAS.
+ */
+
+#ifndef __DTS_AMLOGIC_S7_SCMI_CLK_H
+#define __DTS_AMLOGIC_S7_SCMI_CLK_H
+
+#define CLKID_SCMI_DDR_PHY_OSC			0
+#define CLKID_SCMI_USB1_PLL_OSC			1
+#define CLKID_SCMI_TOP_PLL_OSC			2
+#define CLKID_SCMI_HDMI_PLL_OSC			3
+#define CLKID_SCMI_USB0_PHY_PLL_OSC		4
+#define CLKID_SCMI_USB1_PHY_PLL_OSC		5
+#define CLKID_SCMI_USB0_PLL_OSC			6
+#define CLKID_SCMI_ETH_PLL_OSC			7
+#define CLKID_SCMI_ADC_PLL_OSC			8
+#define CLKID_SCMI_CPU_CLK			9
+#define CLKID_SCMI_DSU_CLK			10
+#define CLKID_SCMI_GP1_PLL			11
+#define CLKID_SCMI_ACLKM			12
+#define CLKID_SCMI_PWM_G			13
+#define CLKID_SCMI_PWM_H			14
+#define CLKID_SCMI_PWM_I			15
+#define CLKID_SCMI_PWM_J			16
+
+#endif /* __DTS_AMLOGIC_S7_SCMI_CLK_H */
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 64440df4f542..69dec312e7d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
+#include "amlogic-s7-scmi-clk.h"
 
 / {
 	cpus {
@@ -109,6 +110,34 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	sram@50f6000 {
+		compatible = "mmio-sram";
+		reg = <0x0 0x050f6000 0x0 0x100>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges = <0 0x0 0x050f6000 0x100>;
+
+		scmi_shmem: sram@0 {
+			compatible = "arm,scmi-shmem";
+			reg = <0x0 0x100>;
+		};
+	};
+
+	firmware {
+		scmi: scmi {
+			compatible = "arm,scmi-smc";
+			arm,smc-id = <0x820000c1>;
+			shmem = <&scmi_shmem>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			scmi_clk: protocol@14 {
+				reg = <0x14>;
+				#clock-cells = <1>;
+			};
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

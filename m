Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571CA606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 07:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lGLvkfwj;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=P6qQqESl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3Xs+c/Ahk+nqdKMD0DrYHRzzktaCVGbLIge8KtIW1DY=; b=lGLvkfwjdIezgeumlLjcKtPbXS
	/nFiWWYhvY/xFR5hljPF3mZTQ02LfnSqEl23rdEQM04i3MjQdDTP7eGOxV+Nrwb64emtr6IrhShHt
	X4fzlW4VpVYIb3iWa7W6BGNtuOhbLGjNKJrvFR21Flf+kYXTKMUECp+CVKw+oJYorHOPAZtkxt6cQ
	+u0gMphw7UMW532wVCAc1Jcm0t550oStzIfaTVDfyc63oMpWnEIWRWCYEWxWb1vbT/sgLYeDt4KsL
	katCO6jkCIVLCv+YnBSq3Db8UXJQNJsrWTN8HlH2ahNHlDmGlz3AjCrL5AYXWQMIi0P/kagIcWd00
	+8MtQWMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvDX-0000000HYwD-2EOj;
	Fri, 11 Dec 2026 07:38:59 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvDT-0000000HYvT-3ymW
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 07:38:57 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f01f296937so5517775ad.3
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 23:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796974735; x=1797579535; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=;
        b=P6qQqESlvz/1vx7sX+Pj8+VBaWbhtX4WM5PLl3Kr8WQgeVLQxbO1msxad3LAFJsLzm
         0j79/tmW+hsrUJljnl8HYsRCw5i9j3upARdtUC+m4v3vfd1YF5+EJr3/XS79ouWjdkSb
         SViptm2OcihccU8DXuoJjEtQLsXp2uGEoQ5wQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974735; x=1797579535;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uIbJxhhBNJpNwTAbfB0XsGYCfu4cRHW/5gjLfrUz6/k=;
        b=gsiZRWb/vqL8mPqp0drXcVTet76s61epMuEV6SOUoX/OyLOApObVZbjudq1sYWPiEl
         T2/iJ3yTtYa1d3Ea+SCiBYYppzIpF2mS5SGPw1qjmCuLskcrOhykV24YyaDLh3c5gLHC
         mHdnCjxWdToYuiqDFZX5kAufW/HcaKTBwnlPSxcsNtP+vhGmDfClTWVZ9a/apz3/7+Mb
         HWfvIKihF0ay9cFphnF4JizLY0gxq1Kf1f1c40U64vXKS5zxA4vwXZz5NPf4qF5xELXo
         tT986cf7TqPyHChrtjZf2lbRgKmpeAOLEQkSQ4jIhoefD9wl9TeDm9VwAetLb8UA9yv4
         BPag==
X-Forwarded-Encrypted: i=1; AL+hErHBraMDEdPTy39d/Jugp+p7LNUFhRKXyY2w5938zCMdjmBWaAayerRDiiDbDymrG9nF2r5JwKWBPHXsa/tx@lists.infradead.org
X-Gm-Message-State: AB4q+uEW7HLpZzK4JAY5ne1gdlxdHT2S0COLOXi/qLq/JCfA8mpW7trS
	GDugiYwS+a92orIwfnCLi7R1neJAZo8ewkG/oEpkmfTZ6lCqrj3kAK9Mzs5HhFLuhg==
X-Gm-Gg: AZFdTZcL797VbnM2Peo8AtP0Z8MuxXQrck813WoQPQIcM/khn47elhHJLDrzkZcpuWW
	NHuFqJMlZ+SvVW8q7BY4D/Q3DobpsHonW6wLcOIrq6mRyyHi3VXbbkHHIwcfhsu3ciGGy+vwh8+
	l3oHzsAA4Z5yXFuUQqh6RYnbdCST0myDmQtYr2VwAYK95sDTHZKR/hc3hfEvPRKyfvlDVSF3paP
	Qb2D4I75Rb1FENJM+zfVo9wt5SoDNp4G55VycldOyYRS0JPPF/n5h7qaBPp3PVumcLZnFBWvQqd
	F8U75+bz2KVc0mygw+2hZ83jJgNCyobb3ztdAevIeFO2vzIirmPWEniGhR5eyhd/UwLKiYOKFg+
	nd+jmlh99jAf5Zm/etfIP6132DWQ1LL1W0nqareZ98xgxiNbkwxYK9/GMtxJDwDeh7+3Vu2v6E0
	PwJ96NuD7iiyCFMGrTRGe4JbsEKZW+nqc85weeyDXzD7gIcWfVU7nPGWFumefNIZjUnLzLx618K
	FEnfCT4mHOuk8JLq6Fi+RrcLyyzgH88yvp2EQQoTm12rRx65smUK9HL6eE4RnuH8znVj8bF8ZJn
	s21JVD0BiiYBr2lwmivjcZ+FBkHhjFDvA8U1A+vX+xOoAFkpFrKrK0i2/nxyev9Xg9RYBGBesMT
	O6w==
X-Received: by 2002:a17:903:1ac6:b0:2f0:60c4:9d1c with SMTP id d9443c01a7336-2f47bb206f0mr19930935ad.50.1796974734682;
        Thu, 10 Dec 2026 23:38:54 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:71d2:95:b758:2c1])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d97710fsm10792745ad.20.2026.12.10.23.38.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:38:54 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH] arm64: dts: amlogic: meson-libretech-cottonwood: Fix GL3510 USB hub nodes
Date: Fri, 11 Dec 2026 15:38:48 +0800
Message-ID: <20261211073849.1659289-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_233856_022840_0B733A86 
X-CRM114-Status: GOOD (  14.85  )
X-Spam-Score: -2.9 (--)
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

The Libre Computer Cottonwood boards (AML-A311D-CC Alta and
AML-S905D3-CC Solitude) use a Genesys Logic GL3510 dual-speed USB 3.1
Gen 1 hub connected to the Amlogic G12B/SM1 DWC3 host controller's
USB 2.0 host port (USBHOST_A, usb2-phy0) and USB 3.0 port (usb3-phy0).

Under an xHCI host controller, USB device child nodes are indexed by
the controller's hardware port numbers (1..MaxPorts per the xHCI
specification), rather than the logical port numbers of the separate
USB 2.0 and USB 3.0 root hubs. On Amlogic G12B/SM1, the Synopsys DWC3
xHCI controller exposes two USB 2.0 root hub ports (raw ports 1 and 2,
with port 2 being the OTG port) followed by one USB 3.0 root hub port
(raw port 3).

Currently meson-libretech-cottonwood.dtsi only defines a single hub@1
node with compatible = "usb5e3,626" (the GL3510 USB 3.0 hub PID) and no
peer-hub property, placing the USB 3.0 compatible on USB 2.0 port 1
instead of the USB 2.0 compatible ("usb5e3,610") and omitting the USB
3.0 peer node on port 3. As a result, the USB 2.0 hub (05e3:0610) on
raw port 1 matched the "usb5e3,626" node while the USB 3.0 hub
(05e3:0626) on raw port 3 had no device tree node or peer-hub linkage,
though power and reset still worked because both compatibles share the
same onboard_usb_dev configuration.

Split the hub description into paired hub_2_0 (hub@1, "usb5e3,610") and
hub_3_0 (hub@3, "usb5e3,626") nodes linked via peer-hub, with the
shared reset-gpios and vdd-supply described on both peers.

Verified on Libre Computer AML-S905D3-CC (Solitude) hardware via xHCI
debugfs registers: HCSPARAMS1 = 0x03000140 (3 ports), USB 2.0
EXTCAP_PORTINFO = 0x00180201 (offset 1, count 2), USB 3.0
EXTCAP_PORTINFO = 0x00000103 (offset 3, count 1), with the GL3510 hubs
active on port01 (High-Speed) and port03 (SuperSpeed).

This issue was flagged during an audit of USB device tree nodes by an
AI coding agent (Antigravity). The patch and commit message were drafted
by the agent and verified against the schematic and Solitude hardware.

Fixes: a702d4f01678 ("arm64: dts: amlogic: add libretech cottonwood support")
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---

I got to use the Solitude board I got at Embedded Recipes this year.
---
 .../dts/amlogic/meson-libretech-cottonwood.dtsi     | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
index cb8b0f98beb4..9af32d58862c 100644
--- a/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-libretech-cottonwood.dtsi
@@ -369,9 +369,18 @@ &dwc3 {
 	#address-cells = <1>;
 	#size-cells = <0>;
 
-	hub: hub@1 {
-		compatible = "usb5e3,626";
+	hub_2_0: hub@1 {
+		compatible = "usb5e3,610";
 		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
+		vdd-supply = <&vcc_5v>;
+	};
+
+	hub_3_0: hub@3 {
+		compatible = "usb5e3,626";
+		reg = <3>;
+		peer-hub = <&hub_2_0>;
 		reset-gpios = <&gpio GPIOC_7 (GPIO_ACTIVE_LOW | GPIO_OPEN_DRAIN)>;
 		vdd-supply = <&vcc_5v>;
 	};
-- 
2.56.1.987.g2ec0ab4260-goog


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

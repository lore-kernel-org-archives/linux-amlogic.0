Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D976606A6B1
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q5tEwxcC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rmrzu9PAZgMGwXkKSp6S6jWhuunR7MjFYJD3J4Mr1kI=; b=Q5tEwxcCwk1xN9lNuYGMRGYlLA
	Ed6qx1OWzS8vl3cVDir9ty5SOO1S/PcQXzcBinA4bRYJJlxmxGez67BdeQaA/zhwndIcqE6OgNezB
	9S+I9WOh3IkmL/n16tSRbSaEx1kzOQ1s/x0ejL70tCgiHWlhKMHroWCZboZYVos1ZS8TF9gEqfG5p
	D4mOM8Of14AxrPuvsqgmpukNU+c9eGZ2u4lYwWXbvltJlfKRV86kxwa8J6Y2l1VnafKsfc4jD95q/
	MvK2ijKJstZlbVKlsyR+SgEJuTxG/DYjrq15rhO968vY2vLcmgrmmA1qesIs1yQ/s2kUc1SRsxjpu
	gZyrMcNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSL-00000004Wad-1vGn;
	Sun, 13 Dec 2026 10:05:25 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRg-00000004VXo-3AZR
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:49 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so16370535e9.3
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156283; x=1797761083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KQOmj7h+JQpU093g9+Y25Yn1NX2xEHTXiXSFs64yfUc=;
        b=PKRrOn10LjctQ12wGoXaPiqjS81y1ZduHj+IURLljgvTLxdrSZFxQRZFnhkwxE+zAi
         4ZbBxuEFjHqN2B9QfUZ2PF26aevsdsFv4M9Hnz6EEdh10vaWqBkO4niBtH/IQ9Z4v2Ut
         sI1zjPV/UZg+HDWvWH81XhBh7KP2CCOAY3K8rwn5PS18mnDEcHXWMsk0nyHggkiYrDZd
         BXV56PxNTa388fh1dDnBQj23zL/nJ8hQ+UclsupfGScM0M6ms38jxn0K5B4Zx5xgxdT7
         ax6ega7AD3vXmNCrNY0QpSZYyGoiBGzW2/k5eH7pNICnlAZC30gMm3GcBBa8JVAz6tCX
         NJlw==
X-Forwarded-Encrypted: i=1; AL+hErGyElPSbq5wXACCPJm6QofP6K2u6lycAAkkh8Hpr/YvMPtgIby3Y9RgM3N/kU6OMx0IZSLQSXvdBBmyZDhW@lists.infradead.org
X-Gm-Message-State: APuU4Z8bxunEiRI/Q+4EBfailBZu2QHZpPTeOfpgRkom5lDt3lDxG6nE
	H0YMgXnGLhIqVzkuDMIXq1pH8oEUahIuioVBll7RiFVkZ/8fDklv3QmF
X-Gm-Gg: AZFdTZet0E/INfR5SBcTgiky6KYQ1yqUqL95TBQ6HMgsE4b8GY7vBY6osHlyuurxa5c
	w+b0EUv3NWSIbxZxbReAcIpaaB6Jk0cQNxzJUqtGc/T4QoIGvNZopWvOQwcC14y+lp8L4nkq4+j
	/XJJLj87A1aWyc8iddmFOQa0v/sZW+B+OIp1va4P7BxsoPr7u5uzkf9jqxHHwSTFkCHmlVAE7am
	nwrCA+z5jL1LhwhnAd4EgodHfJ3h1GSCXFrEbWZrilyo3sGDRd/nxHkm9XK9EdIM/fv17ALj1sD
	ylSSkitveZieW5k72GUFIa3Ry3UEDPkBlAsL7E7J09qUOQy7xwLXyaRGVtzbZcleyKZDFdS633M
	H7SSAEIwE5NbP2HmBHyFQMkTpdAmsTxXhitjWcALmHLfDnvDFwtju2ZpnMBSHcgnrnmAw8VwIMu
	ExguMdP0CLq52GZYDSdOdnvVyNCxmzqjoSup9bx/rdEX1FendOg/9EJMoTBy4xAEdqMp51NB0Es
	WCVT+VH5VB1HOYELiHRAHvHjSfy02b9zTWM2hbRRVIp979EOx88wJ3fcalklwmvIaqCz6CGeYNy
	cSZT1BiX2ZwUav3POPvwc02aXpvYT6nM25YzACmI45jamwlF882qDOGkLRg2GIzYOdJ5LsXmgP4
	+zW6r8GmUIOW5byTne47kQucH
X-Received: by 2002:a05:600c:1d23:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bc368cc6a6mr51800545e9.29.1797156282899;
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:42 -0800 (PST)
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
Subject: [RFC PATCH 16/22] arm64: dts: amlogic: t7: describe the video clocks of the peripheral clock controller
Date: Sun, 13 Dec 2026 10:04:15 +0000
Message-ID: <20261213100421.907799-17-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020444_889796_7C349D9D 
X-CRM114-Status: UNSURE (   9.84  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The peripheral clock controller node maps only part of the controller
registers, and it does not have the HDMI PLL as an input. The video
clock tree, the VPU clocks and the HDMI transmitter clocks are outside
that range, so the clock driver cannot provide them to the display.

Map the whole controller and add the HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bdc519a49aa2 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -268,7 +268,7 @@ apb4: bus@fe000000 {
 
 			clkc_periphs: clock-controller@0 {
 				compatible = "amlogic,t7-peripherals-clkc";
-				reg = <0x0 0x0 0x0 0x1c8>;
+				reg = <0x0 0x0 0x0 0x208>;
 				#clock-cells = <1>;
 				clocks = <&xtal>,
 					 <&scmi_clk CLKID_SYS_CLK>,
@@ -284,7 +284,11 @@ clkc_periphs: clock-controller@0 {
 					 <&gp1 CLKID_GP1_PLL>,
 					 <&mpll CLKID_MPLL1>,
 					 <&mpll CLKID_MPLL2>,
-					 <&mpll CLKID_MPLL3>;
+					 <&mpll CLKID_MPLL3>,
+					 <0>,
+					 <0>,
+					 <0>,
+					 <&hdmi CLKID_HDMI_PLL>;
 				clock-names = "xtal",
 					      "sys",
 					      "fix",
@@ -299,7 +303,11 @@ clkc_periphs: clock-controller@0 {
 					      "gp1",
 					      "mpll1",
 					      "mpll2",
-					      "mpll3";
+					      "mpll3",
+					      "ext_rmii",
+					      "vid_pll0",
+					      "ext_rtc",
+					      "hdmi_pll";
 			};
 
 			reset: reset-controller@2000 {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

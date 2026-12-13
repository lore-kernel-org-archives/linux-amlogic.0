Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BE7606A32E
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kdbbaxev
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hp3345B8Ka3uh50WCos+l10I2O6Q3RdCjf+2ukRv0GA=; b=KdbbaxevU+vM6v9aUe5ZIMnJkC
	uY/PBCCHcuPEIDsPW+/zACLO16vjASlOUNCtlyy4ndJj2zcB9BoraNs2CvkJ7tNMdmbyFjaAyhAtf
	xH3iPiILOyHEHYHDqajf4egDLOvMlx95v6O9S07koODQ7x7rgc5q15rsxC626KQGvCzrkOx33DNxI
	7WPyahLIDYW/GQy1Ezfg4kdFUxf6aI3bgvRYK4vzPsKGkNtGP0VavxfeT/pDEF/yfl3NDwkAsKKQp
	IYrfduVCuPEJZlq3wcAL6p95G3zcTvxjV+1TpWPMsKnjBqH5S4iARlDEm69U07Kkhi17sIR80YwGb
	Ra/oCngg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhs-00000004gvf-0LJd;
	Sun, 13 Dec 2026 11:25:32 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhd-00000004gV0-1kRG
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:20 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1808323f8f.2
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
        b=ap4OgyMvfLlnguFYqey7nlhHM8C3EeBs3Pxx62ydyxk5tPLyoTPik2OyTqIphPpqdL
         hk0alR5x+GbGJTzICBIAbHGkdznfgiw3GtOgPK8gZQDnQSQqzfaZ+C3dqBlwjmSlfZzP
         eQ0jfGxlLZRr+sPpX6FWnNd+6O8yk8Ojlnj1Kw5PDuTZuGA0shXifHaaqjucZLKwXsIy
         vSr/SHNGdQjrDI3WnUSEANCwsiQ9g7Bim4kuEjVa2mHf6bBt1yI8EbWrZoSlaQrDBE89
         UDny2OtujrMi/lu4RbtY/MG+eJ5Tss1WHK4BaFqbPOhlNKzRH1Xj8ayYGQtB1n9Nrnkt
         AHJA==
X-Forwarded-Encrypted: i=1; AL+hErExzT4nb48zaedPadRCdVLyq0OQvve8f6m3STmYek7fR4XRe5H+oyu7k611TCz0CPn4eijRPnNaqBY+eoxb@lists.infradead.org
X-Gm-Message-State: AB4q+uG+hwv20Ue/AINbKVTqYIlRS0X3v05plO9z5uRo6uz4c9L2C5Mz
	iWwhbSc9Zj0+N4kjfdEajJfdIs3JZmsMbZTVRW1PGyfTi4X5WHdi8GoU
X-Gm-Gg: AZFdTZebA9BpztkxtqEZNy3EgwZ2SPNMZG/FTKhAjsNEpgT/SweTKmsAxwAmpW+Wh8f
	PiXm/hUTfq6/J1G+SBRDhCDCyzUwurj4pxPb6m3+rkI97rMrQG1089AnuCPV7yjqt/vSBu/DdxF
	wcOVTSjx58lPn7BZvLrn+yH2+aXONwaww9jfkSj7K9vZYY0BMWdUn+OaUaGmfGQ3iPPtYuKCq6b
	atoi42XRlDfD1z2rtzO6e2FY6xV5HWYAvO5d0n9G8LWd87owTedt3aXYUKn5SdjLHkBMUSOFPqb
	izxj8zRq7XAtuk+v4vsADXYX3HlK4ts9MxN9pP+PZ7i8ysntdxFlgH570ZE+hBHfL+q+rAsBXJr
	oufo73+vLPzROqcLz6/RMWRo2XxlJraQzEJYJ0O/DxhLnHQak+zhhAmS3/Oo35ugAl1Jv9OiTK3
	4Hp2qWPRO5BxAX10aPDoavwm2Ow5nuZO9c54EfmanUTpyv1XoqqjDx2X4XH5XtH2g1Z5jD1bgsN
	a4K4lf6+ny13Re+gZ9HphCq+FWIHHFOREYx/422+PihyM1Zp5QOC/2fyv5WrAekCp0HX6I/bB17
	p6ubEouMTyHhx6u5aSxshl6hTt9kRM/Z3/COg7tQSARnNaNzx1ctGAFqbcpRhh22cJm/DnXDj9y
	xvWQc7vyzc5KuxuNFxG9q2S+a
X-Received: by 2002:a05:6000:288c:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e5587fe349mr5543175f8f.29.1797161115413;
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 13 Dec 2026 11:25:04 +0000
Message-ID: <20261213112510.961141-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032517_522357_89A81605 
X-CRM114-Status: GOOD (  10.09  )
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

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..5e82e736db5c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

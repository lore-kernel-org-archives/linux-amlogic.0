Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E42606A327
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oPnzazrN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QbFEfPzb92vMexFcz+GLkpAmdGd6vAUdT/E4MU7RW4g=; b=oPnzazrNTZy9IRFroYbsUZ22RP
	t+DtstO+8UspP4eLLvqi9xOFio3XSs0lOjVcjX5fM0V7TehJ0xYmS4llh83nXtkAHUG9Hu8+qjcYS
	tSPxO9DVUK5DDOOcJUMqVvy8RbWFOPX7V156pvI7NWhN7DV3nFwfS1IxxFSZ1Das7V+GrHGUT7rn2
	qCRfssMdP6rha0eTvLqnQDXdJzQt5lc3XH+gbIqxFqi8AsIpLCSOXhgxh75zWsScJ8DXDh2tIaubi
	vhgDbcPU/k9y/R7ncrPEH1q/TzIXaiqpvjKRr+e5U7jssylvz6k8bhsuMWVTC0OQUqWLTOqXS/Nnx
	lX2PZxtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKO2-00000002qem-3Fop;
	Sat, 12 Dec 2026 10:31:30 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNd-00000002q8r-32lF
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:10 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so9681365e9.3
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071464; x=1797676264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
        b=SN0xwgdVp07Z10SY811I2MEFjc0/HFTURv4rXh73pErvXYLk3BPpPRKzDVLv3zfu9l
         3G+veiOj8k2W2iHzPp6ezc4/1PqVBocjTYfR4KwIqsJPIe+rI28jLVr5mfO1zLRNyTJ4
         s+wSVkY6eMW4Kkn3fkUFeudLZMFW68fRxmGi8fVCdus+WAlANA1590bFhQs9SCaZt+gD
         6lSSiowjJvuL54merEB4kqQyglDKfYD3d9F6RTPTB45yZv6XIMMfMZHbWutjWmMyJawP
         xYAh80xn01/hCNB+OHxBKsZ9rZmrZqz6W1Uw4hxYkhUkJnd8ic4PObCQ9E2ol+0upiDx
         NwrQ==
X-Forwarded-Encrypted: i=1; AL+hErEVNdwILo9ERHuSGsNf7eT23U/btIK0PNJ0YO7K+3+1Waf8DD1zfjcYpe2l9vI8bqQkseXkBB90j4WtWnPB@lists.infradead.org
X-Gm-Message-State: APuU4Z+wFZwjD2SQNdQwglmrHR65Cv868UqvYwr4NC0Sn3cwYczE781k
	YBvezSiv2W/W+dpMQ3c2Yit71+rAzYw8aC1XuYWM6uS59noxQeqSud84
X-Gm-Gg: AZFdTZcckWScXnk9QmCnqqkiEnjyblogzHJe5IXCSegWHYj+kSQjgfz8M2YwVrwbqEk
	5YU3U+sO84gm62zOENyXlJ8aofwXEtBtA/NQD7oLlWye/9Q/ksguUoepMOj6GnRN0GXq7D+v6HB
	SsFu06tEUnyGQvEIdr9AFPCMgoJh3RnvZOU40bM7Wv+qYcU65PoGEz9BQCW9UNzrTL+YeIvA8Pd
	Pv6cpIo0sXE1cFjD1gSzeWmgZDXCZixGXzGLgRAuSc+t5wqcWnI8M3UqP/lGNIL27cKDIB8FNmD
	FGrnQDX3mvryoIraHWMhXH8TM0FePMX23YpSZNKUJzX9KL1D8+CUX5Oi9o6ktNebDesVKKIm7ea
	BqBBufPX+GerOt0ZfHazeT4gJtGBzot/IHgKnDy07BeYhQllxIbqZ9NxKvilhytUOLNtftEwZQa
	lgACMcCA4pBjiyhjVaxrzmOuUCkH1ye7c55Z1OfMfWMuuhEaqLf+V0t7wf13Mhx6p1IZW/lS2GA
	2kv1pIeOE+SPutL2GUUhKGJlq9rC/3kFWR7prHjAzCMAIbetpjFZeu9hT0jIM8kk5tqz6aARbY1
	XNrhXsHIqJ2Wtx40LLcsbYAQwLoTIjzS9709hRiR5nPyJ3F0ns3odt1ULFjIRmjLePB/EYHLwXA
	6S5nS2Yovgo4/1jbiYJdlvXXN
X-Received: by 2002:a05:600c:4e56:b0:4bc:3188:e24f with SMTP id 5b1f17b1804b1-4bc3688fc0fmr12167515e9.7.1797071464025;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sat, 12 Dec 2026 10:30:51 +0000
Message-ID: <20261212103055.170862-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_149385_F1523376 
X-CRM114-Status: GOOD (  10.16  )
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

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..28c98ce13526 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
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
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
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

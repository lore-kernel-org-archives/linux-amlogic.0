Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150FE606A325
	for <linux-amlogic@archiver.kernel.org>; Sun, 29 Nov 2026 09:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IIP/Rz5g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Nr2G6KPL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kJVIyhkDx7jdA9PeOxVhwssiCwRnXpFgi2p33otvEOk=; b=IIP/Rz5g+XhJmo3o9y/zxnrOAO
	h6FPS7hYx7UrhAJOMPXB1R4S+bhew0aCDc9kXtc8ODKZ8/j8wzQuS848/zCr39yXDVdMNjOs0yA+l
	QZnT4NcHZ1cpUZes0Y83eqFZ3eDUN5/CfRVsr5fzQh3CjDYO6aIyMDMM/LUOnmcI7aX8lyhvPviW2
	nOTpr7akQoB3lbeQ5FjG86l5WCdw4gRjiNtCL8puYCUh16V9s14CsPbclR6u4EGMPJaVYIXB8faSS
	/41HLkO8JVHur9y0K+4Avj2Jw0AG0NqhsBnkGnnEKm4cFODT+cQiJw4x3G/6YeD7cGXBVPTCrcA6a
	DHx1GmjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbDd-00000001kMf-2sxT;
	Sun, 29 Nov 2026 09:29:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCq-00000001jqu-0sGL
	for linux-amlogic@bombadil.infradead.org;
	Sun, 29 Nov 2026 09:28:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=; b=Nr2G6KPLtX4Q/057lKgFTV+SNC
	T8o78SM5+YkUKBHG+6i1EGGSU7lfYVXOrTOFOuyjBpXQwIP/j0xsJMnVTWgCd//ixXCfXwISoeKRw
	nczfxfFR3UfGAiYXvQ1cZHpAIFCIS6iB3C4N+2sCGupRo/891sVQhDN7ScoxFkxlTj2j1wr5h5ceM
	iNjbka2plD/HXzfDCFscHo/2K5qMuBazCB/A2KcgHNb4dokNYcnmTbzXV/ZSF0gDsL7RzlKEbonp/
	IEWdn3ZBShJXfh1LghnSWMkiXA6hhZ42A6btxYaZJLIA5PhFzzEWt8NectuwJnE9Tn2IcpL9uUprL
	2pbVTR7w==;
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCn-00000008wNe-0Fih
	for linux-amlogic@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:22 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4b467581b98so88926295e9.0
        for <linux-amlogic@lists.infradead.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=2mcYYReq3VpwTBxnZo0o1mZ1q395vaQRaU+8RHljmsebZgOQ5fox1BOclzSET3ZRkZ
         Q5Dawhh5NesRNsd1devmyVusaFKMRaGS8w/zrokhec+JW9InDyEXGBFK3qZ01U98Kn+e
         gOa361KT7BzgvEa7j3IAUlk17RcAk7LtUJISkCTNqe6NR3fK1AbpNEXzHa2IWpt1+6Gf
         Fw2/OG0wuaScCp6Ym57ZobhY8Lzf+eNtNdbxp4uMTaroe+Yl6Pccnp/FzTDdwRX28UPj
         nYOd7QdsZRKrYcfrL+jDYKzz0D36RS2ayM5MKz0qdI91Pq8VUj+0EYXKPEK0iajGw5B+
         c+CQ==
X-Forwarded-Encrypted: i=1; AL+hErHYCMsvSZLaNfYvnGWfjuBN0VQDdd397TtU6OzeNwgOM9a2gY2yFfJq5+TVfFv8pDEWXGfgqcBRgkwuj5/b@lists.infradead.org
X-Gm-Message-State: APuU4Z8rNZMxODN0WHaHmBa+J7HsCLnknx+STKwSKnUIAKzfBC8gzT79
	OHBSAVT0zTg7KkYzH5XhAfYHYgBcV8KsOKBl9d6OqtQpMwnSUcM7T2Ai
X-Gm-Gg: AZFdTZfSKkTkuhn/T3zKAoai+FswPhYz/xrTpluvMWMhBaAU9rbVqBAuijY1w4uEZa6
	lrxq9KfWBD0lMMQKseLLHktvjswvCqrNuV1lSHtgnWw2lp5wGawPPflEGlR72Oi20fkncKaDCQ8
	6lUHbJFFdu4BbXWDPnihI0IL9+66MYBx1li/Mzo8GsJsQfHynzEKUctCv1UunegbEArUyZ+4Hp1
	N3Xfkb1DHsKsEq+nyLZGeDXS5E+V0HG5FSE0VZVLhi4F62cJuujERgvrp7dLP1xKt4vjStQ4D8U
	xx0Us62UN73noI5zZCJi8Oq0iZj2g5mOiZAe40fX22xQNaLgA+/wBmKtIHHnGcZnsI1RY/gikos
	UWroEnM+BUB967nx/GZwSmwJ0SHWW8i4OqB+GxApT+BFTAIIzg+k9HudBGsBGc82Bwp0FSR/Mjr
	ipE5RepRPhg4yM+O7uuyYkvmDILLjB4QPJGcclrDdmFCP4Wx+rHNBktZGn7/ko8JB9HtTiSfJbH
	yZinYMCtFbuYc0xBlV1qEUmz32tvIJE4Kp2+sx4z4vUQmOONsH4LCHuUoet/gXuSJD3OHwvJ9PW
	SHEkOAYXCzPbTVALBj8afr4E7kbUqUqJArDkFitrRoLRQUX1D32+stnqJ26l1V7vUfwUsGpPBcO
	ciVNBVgkYepKRISkaPeURweEk
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr604758265e9.28.1795944496191;
        Sun, 29 Nov 2026 01:28:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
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
Subject: [PATCH 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 29 Nov 2026 09:28:07 +0000
Message-ID: <20261129092810.146043-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_092821_352891_F832E213 
X-CRM114-Status: GOOD (  12.20  )
X-Spam-Score: 1.1 (+)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

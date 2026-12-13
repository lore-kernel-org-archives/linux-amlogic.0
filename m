Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1EC606A327
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FdOZahrB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GJfYTR3IdtKWLefjitaffnSIVDeiBfgYX+C8Cv3aKX8=; b=FdOZahrB2o3VZ5NVRObkrnhFmT
	ua5BQf2DBOlB8OeYKy0lTKSmphxZZE5fZXPvr2qXgAk0mkEMI0PTLgmLz8Kh8aX7CHiyREksp1AjH
	5PBijVsBz5+0pFohrpa43NLwh+sF/iznAlwfSMjKjqQYsJekvCJOch85//IdRXMU44creQjesvwPE
	70JG1JeH3J1KP6ODCgGLXqY5OC+cIsBij5x109mql+qlDLB30bQpkSgWljDahYX/tfZlp+8jwAo3w
	G+5l1ucVqkuykFQLSolcQl0ZYKmfdZYhbCMj5Qpo/AK8vLCTIS7xydECQ+IaRui468IHw2QK5KVo3
	rdvfuSTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhu-00000004h1X-2zm4;
	Sun, 13 Dec 2026 11:25:34 +0000
Received: from mail-wr1-f49.google.com ([209.85.221.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhe-00000004gWc-196n
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:21 +0000
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1628886f8f.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161116; x=1797765916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vXvClA53BsHS52Mp+MFIac8a2/eddMfA5VWCEb/IIq0=;
        b=dM151+S/kKdrj38sZIHKZKVPpSwoaxos5IJixq2rfctRg0JjgAFagswjvTXJsbJFBm
         PepVM7TjJlBi/brcBvQYFBGcvyjyfREkEA49PdlBncoe9unY1RXpdfffPtPDmjhEfWd9
         AtNWQ6djEe6JcMZ4+FTwEV3UbABPMbni/S72bkKWq+oTKWHXaC+3mLE7MgY7sNCSMzE8
         5IuwvUlnbBujLBeI7J+RRTnPEIMiD49poUEr3sCQZMco+aiLGdTKSgxBrLiGtCF2ZspL
         ujQBkRV62SwrTiFRJaS1rCQ+uA9aWdZX9yv0cSLZaTdm9SvrQaWMMoxLEeMfp7GeJx2S
         +ipQ==
X-Forwarded-Encrypted: i=1; AL+hErEbyR/Ws+tPceiDSZNRkj+x48NTXSHe7M2UW1OXhH6lu+UA526yWQUUhtjWMN4JfqAgSldh0lwkQ/8I3fGh@lists.infradead.org
X-Gm-Message-State: AB4q+uEysD/VgTRpREVZQYb3P39GmU5h1/sAsGgREiKEQKBrXM6rrgQ7
	xC6WGxitxn1WnPVz8cc4bZPXVhodYHXtSP+L6Atrl3rqJWKn/TahlY97
X-Gm-Gg: AZFdTZeVF1Waz1Yxk5At3ymb2XGyaDd64OR5nMusMouQSU8VbVDIe22E4oVPlPH/C9M
	yE/AbyJCQxN7ul5R40DUdKNCInaD21bDXy134AeIANgTGyHeQDqTkqg4v9tJKsn6va143zO4FIF
	ur0FcCyKpVwjlJO+Q+8/1d06fK7mAKgFrFZUbOflByTmsuA5J0X2X1lCxQFeKt7QK+ABbHCwbZk
	2HLCUjDmVs80uEBle8CbJoJ2/oW4BPwRWCyiZmZNKhSSA2TEwFeysUzGhfT5W8IY+wKt6t7g9hl
	6LFpB+Br2jvGBuLdQ49akDH4xGe5fs2YGNQ1AxmlVW3wS2VMBcGmR2Zi1xjy9X9Y3wjMiRiMi3a
	EwJU6h6Y8hi45PPiFzU8ozqQBdiTGIeha4vHBuPSrmMb/FUy0WF2NtH6JcnxpjHH1wVNZZ7d3kO
	PNNUA6eLMtr5ErbrBHQ9PNb+NC2Z8Ib5UuEF5kiT0WafkhKDhSI8KP/sG89I8uM9iZW709sETLT
	ixyZ6bdepZ16fiswuAGKiK0wbK7kspaBngNpFCjdj9PcimMshrSs67y5zhUtHOrzU89+Q7Itd+2
	9eLyQEqS5IdSQ7ZaosXM6mc+bE/4GUQEqLB15kUXPebaUyhJoB1Tspo8KV/ttfIqLiGpU+CHRNi
	F382SdsvmSm6JXW84A0QTeQEc
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id ffacd0b85a97d-4e4e81936femr6224660f8f.45.1797161116273;
        Sun, 13 Dec 2026 03:25:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.15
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
Subject: [PATCH v3 06/10] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 13 Dec 2026 11:25:05 +0000
Message-ID: <20261213112510.961141-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032518_481920_57C4D453 
X-CRM114-Status: GOOD (  10.67  )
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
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

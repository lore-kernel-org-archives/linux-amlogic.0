Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA698606A31C
	for <linux-amlogic@archiver.kernel.org>; Sun, 29 Nov 2026 09:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sIHxqpMV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CImbl85vwTJ1XjpHLZRMYrpxO9RpvtAewaI4Jy3hKH4=; b=sIHxqpMV63sNIRQA/T/WjEyPig
	6B02r1yf6b3vsf2O9Bw22bapxaGVlnsbTTE1dP6nBb8tG6XhzSyZ/fU/QjkQoCr9YdyfydKomre7Q
	djElpaBixljn58BfrmdslxwMPGgy2mJ1EdYUIpjfIB2esZU7YZDGnydzLcqOcGj/o8N9iO2oVVhYG
	aD+sgepTEX1dDcm9HF5IfOmV/vfw33a/ej/ucvfiwSgp0HdS1jiU6f64Yc2ZLR9XhU7FzKMyiy4LC
	S4P1xpGjhyUtN6vedZQgCUXOVdCFSW2FexId773E463xm8Z6foIdtWnNe+T+m/DgrcmcgrwuE+5E1
	kln13KWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbDF-00000001k5l-2RCV;
	Sun, 29 Nov 2026 09:28:49 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCi-00000001jdN-2TUm
	for linux-amlogic@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:19 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so99536795e9.0
        for <linux-amlogic@lists.infradead.org>; Sun, 29 Nov 2026 01:28:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944495; x=1796549295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xWWDOKwjwPvqtSv0ajLiTTO0FJTx2jDQoDaGg8bKVEw=;
        b=QaAGiPCbIEsFdMkAUh7VIIIsWgWOjBbrH/SxK1LCLuyLo01YTNfAMYyErQnwzM4JKG
         h4zOFfBcMc5LG8WTSr0qMHfMERLBGMQ5cHgNQwiScTExoDO7T2zJMyF1wtbYevd4aWFc
         IN8VVNk1U5M7X5BWglgeFqJkJ1pbEl9A+rk/KLIMrlglIU/KroRzSEWHYCdeFAlGoPML
         V0CDx1gX7T8OxPXHcBrmM72FnE9ZhQO/TE11ugr0EqPYkZLYj4laCUeFMxE4M7NVEe09
         hZlq3HZbsQWhDAoKajjk4zRzpGuFHqYD68koCGvtAhnAK0F0n48dsyIXcTOBwdyKC1oy
         TR6g==
X-Forwarded-Encrypted: i=1; AL+hErGbCsgqIzo2RTBovQDPcy04X74UasDE2QWvqgZWo7TYDhy9H6y6kXdB28HCj6DtFqPsj+4ftwLpS55GDzgp@lists.infradead.org
X-Gm-Message-State: APuU4Z8YD30M10KoOqrpQKgOdLsWpmFFCdMcd+ZycmXMfb42Ys6th6p9
	qldLNlVkbah3hvEhmwSXPazz5CuegJYTwY1JUkUdy9rEr4up05H9udhg
X-Gm-Gg: AZFdTZc42aSBJDNJ6VnjJ9qgagU7SEuUTvK4PUwccgBTnEK82CslYX5kUaeXpz76NNG
	1VJ8lK2oYi+f3dBscFYrBjjx/3Bl9FASM//m7oPzjXv9CchA0MDXIzFMOCNE9jVtpIOA8EdDv8K
	ahas5NfQ0uqRYDKKy5fhUcUJTdb1+HvaCFuD1JuTAWMuJ/gwEetzurIMWGr/RScYvdZCfcqpRXm
	1hs3e24CPJwMI+USqEnrQQ3TGRGcDyNUdn/BdA75KfhxITgvDqimZgSySiQjV5fNr4rQTlXRCnC
	zntFAZAYGsnJ3dWzobnHDwiBw6H9BpfJUzzG+iyfs0MJytBVxv0sjsbi6Tk/kn4fmcpo2t8W6by
	BKvZZ2Ict5huIlf5NZAQ60c0db2ju4BoJWBkdpm7t8wTAY5OQSjK7x99qc7+Fyd8Rc8Fc4qqEWG
	AEB9b1fdunPq/2piBII88dNZxdCIU5E5V242pb3VsMUUaUSCo6a5vQBcICLyiBrcFtc/2J0hpGe
	ULGWieNsIp2z9YWiZQapUVR3mX9UsLFVXWbwKdJMivz0hilEIFonRUi41ohCsS0lyf/2IAkaIfq
	bf0rPaqMr038CQQ5FWgSf772s89CfEmQ4Mo2BFXn7p8Pt0HYC/oNrI4oE2chBF5kfHD14WgbwW3
	wqj9CT7m1AM6br9OPsIPVHIeb
X-Received: by 2002:a05:600c:530f:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bb8892a21amr551581225e9.34.1795944494648;
        Sun, 29 Nov 2026 01:28:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:14 -0800 (PST)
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
Subject: [PATCH 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 29 Nov 2026 09:28:05 +0000
Message-ID: <20261129092810.146043-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012816_694159_32852270 
X-CRM114-Status: GOOD (  10.70  )
X-Spam-Score: -0.8 (/)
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 6fd595f81a30..327b0ea389e7 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -120,6 +120,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -147,6 +151,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

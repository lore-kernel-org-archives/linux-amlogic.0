Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B2A606A32F
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A6PXOTBP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gVIgeE0roxZTEzRpMNFruYAfjWa3mYvdRLsbBjdJECA=; b=A6PXOTBP/jHHaLv0fAWyfedEB2
	yL+BimqARbDzArDQ8IHx7yPuQx6/t04jufpB+sNUqaSN9VM/eUEU7PJbahY9sl1utI62FxkxKggGS
	D+/n+HtkvK8BlyH0sJwjpKIITFDDpKTzXaZG0jRzDNdGgxRj2MbqiBcPIV73cM0ezRnO6KEhDpckb
	CZwdNFbtOT+1856JvXAdFSh5EdsID4kvgSugKfZSWAmfpwnLao9hWcAzl0hJPFhAkCSWNCsM8KYYZ
	+64030Au3ZwP71rs1L4J5Ct2hYk7cYkcOEtLK7Pyz2yJq92CAJsucluyq7g78OdRCWvL+PG0PGFYT
	xRPfo5pA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhm-00000004gms-1bZB;
	Sun, 13 Dec 2026 11:25:26 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhc-00000004gTz-1Gyz
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:19 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-492690dd5daso1772030f8f.1
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
        b=JczQyYqHiEi2g0WGT1hijivXnidu3XU+bpV8ALIWrTrBJs+SdwwvDsskLSKntXdLC6
         EjthyiC9nWATJtellCvPt+WeqMdZZyqk++/iiI7/N/XZ4f4zSRgjpDg9aLH59V1Ewg7r
         m8YK/SliRQ69scxSVYzSh5qdRbszqSgGGBXJe8n3zUoxa4HhprRDE2wJtQ0ryjyVoGgF
         N2gferjYD1KnmouiZBK2WnBllSDXhQwTkjLswVRs1PCREixybOraOqr15cv4x6+XgI27
         EaxlbhfNAyj4rR5naekYXVQMT1X1bNGWMt91ScR/fOSL2dMhhKCBBEoQidSW121YQX8f
         NQIA==
X-Forwarded-Encrypted: i=1; AL+hErHYPmq7rDGVNrJgs2wxRL0l7vVDdYcZ47M3zuNSKG7EXQPwUVgLwaopKYaiD8IpuUFbKQ4eEvFxEp3d0cSM@lists.infradead.org
X-Gm-Message-State: AB4q+uEaNLamSadO5V4wSuevEw5a6aJfJHCmeRtE09nk+tIy3Xoq43Vw
	UdlM5Nq4ckfWQWD11V6gpk/4eOW3c0TZXa0V9PZjcr0HDpnNLwl4w21K
X-Gm-Gg: AZFdTZfg00WPXMcnkLG1ny9HSbBYq+Z0uB0iD8fjLP8ZmQkBKGsKyx+1Buxaml30BC5
	EzrVDFMO5V7jns1zG0qVMM8l96qgm45FB3/gz1eOxApZIKfAwDqPgxGFcgHlUXpOmTCO/Y1FXOz
	bPIN0Hastt/n6SnVtwWSglrK6PXEUpgtNFuUKpybpUFEs3eFWMNAnM7kp3W4yXPhjKjpPy8SWhc
	2c6OrllJPUu7xkoUekv/PM7PB44dvKl80X9WaFO4cESyXEzFwUXt2tu2FOhWmLsNUMRXpEokLzC
	vkOESHqGCLqFZN/FGYXeCS92OW0r2TREZeQnwzelC+bw7CXQ+h8ln0exI7b8oVVhKa5eYpdCcSL
	0GdTNgAujsnAGYUfT18opoqiZZlfKGTwY+S/i3Ra5fCTCxB21XBvn8xmiGzsZMAnuF1tAa0ljdu
	Dynzuv/Hi76BC9oRul44t98SPAVbW5Znjxk8eeUhtVH0aa3SSbEkcc7Ryu6LG16S3gVIA9qv46J
	xu6YO9cfJ9daLhJkwvJIKbAJ2QSe/UdGuH6lXLTlbxkRGgs3S3PRyvBTXkTVZ0YP6GXxZLRFMsv
	iCaR6A+1uvVEun9PslF7AMyG/GwNAea3K/35ZODBjVyn1+VmhKFTPtN25flC9s7+KikfL8ggSxo
	EisqEYL8ql2EXmtxalATRm04i
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4e55532f2a1mr5186740f8f.1.1797161114622;
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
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
Subject: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 13 Dec 2026 11:25:03 +0000
Message-ID: <20261213112510.961141-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032516_454474_679C246B 
X-CRM114-Status: GOOD (  11.71  )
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

The power domain of the controller can be switched off in system
suspend, so the controller state is lost. Reset the controller on
resume instead of trying to restore that state.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..15725e5e8322 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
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

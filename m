Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D33A606A327
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PkUU2x9q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M10RsU/ibfLvEPUQsdEJsi86dcomhwO4gwtnoLv05/o=; b=PkUU2x9qUC1qQCvsRoFYSA9DiU
	txkYjHaacba/bJJeavcI0oejcobJJGPcGF4K3OTYQ+3dNen3VFOhAnKH1/OzcNc9T0+IPDWlyxSQ2
	u5oUVyabcMaS+W4UKBWutbPgV0698guEYQM3iGKz27eHkRTXTEdyhyiha7inz9Yk+kqa1/Z2ox8D4
	zgoP2Xlt4da0DShPSHaPNo1tUUrSsl59c/Ks1u8OAEpSG5Hp60Ljt0pgWJxwdsZNqL1p5lYzDm3vr
	WJtDbh0m6IPBGmmomhPwO4KS1RTRfKv7PxCcfdTW7xZI0Lmqp7MioD/UZkI6kE+4hZP2WKKHOaWKl
	6MNEiBtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNz-00000002qYi-2eYm;
	Sat, 12 Dec 2026 10:31:27 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNd-00000002q8L-03BT
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:09 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so16894135e9.3
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:31:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071463; x=1797676263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
        b=XVWYJNwsRbQdpuYE75hxuChImQw5lJsaEEckO/VHdmWMPclpjIJvTX2OWRPcNdbhB/
         YPLebLGeKQb3Vd6O9ndLWhPv4puVGfIEfO2E1GazjSNslriiCkS5kM6Q3TInuP9VuWCl
         tLnm28TrlUJarI1fSOlGph7yw5cIgB+XG8kqWsiesiLEDroRgJtFxyz3GjELhjG0a9Wl
         VBFndVFQ2uBvQOyLyrnhG1r7Wd8sJ+oeU5iB+tVZ0Z6NC5NKY4N04SDcMINFjbSQs5+D
         ryoaM0qY9jJOFqMJTM5CmQo/IfEYmaxWQHxj96wJQP5UmgTj0osM603IKRfeIdUJ3Z/b
         z9PA==
X-Forwarded-Encrypted: i=1; AL+hErE43+kvtX68jTVlxBV67rW7yLt9flrfIrTe6nwoh0tlHAtuF2fnYIk9Hnqn9+QYCcKn22h6I4FH8/nD6zNK@lists.infradead.org
X-Gm-Message-State: APuU4Z/t+rFYxtiPVoSAGgCNzaGUAgLUOS4XdhPk0rOaPvsDzkF8IiNQ
	8Gf2xa99SNcZrtSqBVNpyEeHYWkfxiYxGTc3iWPlNN0dM7BgxcL26zgJ
X-Gm-Gg: AZFdTZdcV0TzTM1ifde24eOJSCfZ5cZh+1FD8fONx4hivX0PfwsiaqVX4DsLOjJ/pyH
	dKF2dxM16Rh1Be5wvBCdzfHzxPZ6FdLc/Abd2+yd/xa0FOu4HY3mYkbKl6LpmtCLb0ttIGd4pEP
	fRWmSKNhhCYvpyDVlPmpaxE+h+/l1fDznp00MmRaxK1Xhnkwzg8DbOdviWycv9HYuwBjRAGZ423
	w5fiWA4Tn9lFWsnS6ylFO1AqHbX8e8vX5jc5hIXAABvdAVFMQqf9oKWRccP6W/JvpaIXYT2WIpi
	SaZHd1ipLsfj1iX+oDaB1eYTeOEgiI0IZwhjeHUbTLPYs4+sXdssLSJtqOfieGK4HU6OgSRNBjf
	uRVa/sGa0QYo3f2/CqG0R+LhfeePQRx84BDDvVBdb0mx6LXhQhL6hsSxHflfgJAJqpurPdhnCiG
	VJWqi607xVOah52Savn9qrQzgcZ2FuELPYkIOqCtPplEcB5GD0/67geMenTy6RxmmoG4wTRgHx8
	gQk3wv3c+7OGMyp8TCewNVjxj3+4fgqGHOTti/7xYpYE/F/8Asl5iOh9I0HL7P5IQ/6C4GWwlDF
	2AGYfj5KE7yUoPkmRoXfoXx6DGn1/yGs5Y9T2mp6RsWv6gWNMFE3dFVarbehMy88x38K1VnKBgW
	CTKY7Fr626ESy55+epcQDIdOL
X-Received: by 2002:a05:600c:678a:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc368c9085mr12681795e9.32.1797071463079;
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:02 -0800 (PST)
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
Subject: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sat, 12 Dec 2026 10:30:50 +0000
Message-ID: <20261212103055.170862-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_061837_4635123B 
X-CRM114-Status: GOOD (  10.70  )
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

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..4a5065193e39 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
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

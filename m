Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E7060A3817
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Et0ZXFbB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XU5WGMeQhhe82fy4yQYHeupc9ubOUVkXMZr5HMG9a1A=; b=Et0ZXFbBMGIS/OxYrI7UydtIwa
	c7zv4/SmigLdLRyuzge0gerTr579A2fNXkI+BjlrxqvKaI56K5Wk1lffd7AKULPy8ufbp0Rohr5G/
	59X/iNE8jHXq/2gOOwlM/kIheGXityPlfhuNw+nbQqdVjEcIIyINUlZh8B0MO76NQRBpaMyzuk1I1
	NJ3vjD14iLkaUO2YGZ+gR7jll9PKIub2tA9RyXJrOQNlkh6mViRxQcVZBFBzZs20ADBj91ny2NOIW
	AsWb0H4A7R+fjx59R7Rik0uNYruLwWVUN4AvQ0ZwpbQbRE6IyBhHcyGTFzCAJNkGkhy7VDyMHum5i
	YBcBczDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRU-00000004VFa-0CDX;
	Sun, 13 Dec 2026 10:04:32 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRQ-00000004VAN-2rIn
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:30 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so200945e9.1
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156267; x=1797761067;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
        b=XpHqvThAWaZXh0qvcK9GbEqYndAatw4nPPjkCdaoEDdngYbDRY7Tq7VTn4xpZUBRUV
         QaTYUj9Dd6KmnuLTvGpGF65cON2zISvmcRaFYH/mzs+e+mpYsechB8buHI1zsRUavHu8
         jYP2Q0SM0hr5re47o635KxHF+dYIcViZXfhES84n8i3GfmofFNwtiBn1TsoguUj16Ijo
         zxTi65TH44cKKzsZIVj6D8PlPkV58c1v0fgK9WIg6d3RgxtQO2yKXQ445pkACCrjF5kZ
         FNZKFt53iyeVYzHinGTAlFUygywfXdKT9aCg2gDLtM9Hr8umIS6uHM+K2OxirEvVjwO3
         En9w==
X-Forwarded-Encrypted: i=1; AL+hErHQxRsf7BsPq8EG7+If5z0uOHywZyUfu5YoWUq2Nb+9CsLtAcBdlE+ETNlHOP8nfkNy3j6lhoq3wrLa4/kx@lists.infradead.org
X-Gm-Message-State: APuU4Z+l0OiDI3FvmQrAnNSSl0h5xa3zyGHFns9EYkmUIdu62QeyOoib
	voKX0I4FCxDYodmHeR7R/AuK9Uokr8/gPyAujTZAbx8Ird+l//bYphpD
X-Gm-Gg: AZFdTZcPmxbwVrC2+IY5324xwFkFQGzUv0OEBR/+PYmySl5yhVfDCVuybT4dj2VKszq
	w4rNSTo5plWKdOXi4oq0iBNAKi2oiX+EFfXwy19+bWzSjur22BHOXtf9/XAHsZPgrp/iXcHJHRX
	wSU7e/Z+L0ufGlfYfWrY5XZcDa43Y65+CHEYYkYpTpAGBTbS9qfxAomU/WLxFpP64vMZYLkkha4
	Zg4ry5cNGC7mWr4T7OrMkHOYTkHZVMI4lnlUE2hgwlYI6rQBpwDJq5qd/vaDLeoQgw0NCBJ/cjQ
	UK8rN4dELPOGKYU0lEgyw2yMCUhKSc6NinuNG94BggGgb/NwNXkOOaKZXx8CXqaTOaiD0gHG2U6
	yMxde2BE3BRN/RSnkiF+XDROHeGLRGJWaYYVGGv6gJqAcBmt7p4gSE2iTnl20xEHE/HLHPcqUwA
	tGZrubRkCriwRx2fG1iol0GUYeYYwyRnD1SiowCgStOgKN5FKSSExAzmo3+9ajq+tfG+fEo+Uoj
	CrQudi4uE1SBXR9u/rwbgdwlmeKA4nbxdu2Hdf/1gi2Di2pO+HSHWjShFaNSAg+FxkihjQoXjhn
	n+zUM2EQ0dpbEjP3iAlUzWsyil2PNFPO2PRqqR2RhNC5V8bbch+JY7shnewls9gfCBk0htXm2SP
	kXCxmVrxi2rXyWCXR/VUtUPrA
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632;
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020428_747073_DD21BC24 
X-CRM114-Status: UNSURE (   9.91  )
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

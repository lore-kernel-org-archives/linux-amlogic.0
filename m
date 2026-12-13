Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8516606A681
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hGsnDibx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Wp+2uRrJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dxePZzJctMCEPLrKKHJwn6SRqVyPQW5dpcTky/Ngg74=; b=hGsnDibxl9KDq9bDEvynah7Ih+
	/OjAmfOZBCEVV3fXKdbyzyJ956cfKj+AcpG1OBLhr1I3xoAhct2h3XdNPB5+iWUl6mhszav+r7z2G
	6oxqICd475Xm4+3ZS92pZKgl4OXUDD7iJivEPkdW3XCBcvnrdScYiZPXmjFpg7Ic4A8jWILBbmMMz
	/46lZ3tvgzbW08tILOUAuiFHNeaEQnrCnPBm06wm0eXptz9DzS+N2muiGQHGFYoyI/AimbGNyxMcw
	0Zalg3NP03btDsSN+thnPKvSHyFuzNUL8a+CV3sKBmN3r32cctwAjFkhz++LQ7+vMFWK+E5l75bfT
	rKZlFRww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSS-00000004Wqe-0BB4;
	Sun, 13 Dec 2026 10:05:32 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRo-00000004Vnu-1cg9
	for linux-amlogic@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:04:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=; b=Wp+2uRrJxprTIeVhTswyVHWoEf
	OmuJhbyB0UV0zhQZPRN01/UIxxdCo+IDNcY0SgyrIpG9SW64A2JdMq+lVrC9OinTzNwuBktYeE90m
	1JXLvtJTu+x5N1RPgaqbpP6SMzPSUjW32ccZSM7UpWXJSa4sOR7StKHm1Pkks+u8mg9wA8Q2kUv5S
	ziuLrslkv0OFqttN3L6zVo/1kZqbrdAJByNCNRt3eFEJ+nTO8w6ZXW0wSLH0E8SYiPcfNQ49BCcuI
	z9LaVskPW0/qAsTHHUNPLgpFEleo9x/NgBajjm9XR4fEw8Q2fHsHplF788v+hjZ+VtpYRZoBMpz7M
	NqKCsNHg==;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRk-00000001VLx-0gH4
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:50 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so1574365e9.3
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156286; x=1797761086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
        b=EpgnbhlU7PZwt813QUtR57OXoq7HZfnHMS/pfrIHoAGThLknaYz3OeiYlddSssIE2t
         7YFwhPR2oJTUrpqIF9mTsN7gYpMvEfZPCZBTj2bbHgaiU+I5gNErn0JgU6wB5ep6EXcK
         usAqoqkY+RoFUFjEpCbujo3NtrR6bUOBw7ahYmWhbYqIsvnO+v4QBN0oFGiBBFNy1Lyy
         sdImKZ0kV50NPPcCMEpBxK+LPgN4QxecZ1NkTPEaSvAi5bw40FnEBtRqstt3AIY7CfaF
         1ZW1Lg1blrO90de+i/27aGEoyaWCeRSBUypuN/bczbKq2/pZNhYwrrb03gcDq/D/IGzO
         gSeQ==
X-Forwarded-Encrypted: i=1; AL+hErHKKIOvgU1IjZDPVamcXToKLq8lweXcc2Ok1+ZakAGr5xtA0TX6agDVTcyBtWmxts46MqZ+/onAabhg1x7v@lists.infradead.org
X-Gm-Message-State: APuU4Z+mLdUaUe4zao952xOBRpLlaEUwP7OK6Y1JFwhsDdMlsTtsW/Qw
	og3uV7QvSpDi+Qst79KQCYfECLVa+/975SJ6MxSV4OwSJdNpdvLtN4ap
X-Gm-Gg: AZFdTZdNO3p8/9nb73ZnYHtkF0m8BFCm/5vZzx431dRagnEOpm7NufRvZGPkuEs18/6
	42NvfW27aGxv97wxzcMbL09+kKppCYrT23UfZ1b26qd90NadY4bi2I+6Kb2R13DE7PDMwR6Hh22
	AEKjznGkjKKpbbX3tcZwVLMXIYI9DXeFGl3UfsTIGmpmimh/U497FC4DjzqWmmNZ9d0Ack9i+iv
	7Kpqm3jzwyPQDO0oopRm86nDkbJA4chIif0F8mR18s/VzSLYu1W0Jd6568/aOd5H7HYQUbzMu1p
	+wPmXgZprCQtuSGIDbrJ1CGraUMnG3zptrpCqeouVMFpzG+u71hYbQPe+ZhKoHrK0jGrKM2DIoO
	fLaoa8/iQTk5LXBSnnJ6eSE6HKvhACNPI0ZHbNoTEDYNHgiR9VKeYsT8JISEb4hd3KccyvIurYo
	8u74jZmMjXugJB4t0y9Sz/a1HtQj/NDo0GAGqDnGjAwU0t1Hom05ENeGHVoyACnJERSiEZsDfTL
	BLMH+iEg/GdkTLBIHhha48Yksa7fp7F5teerqOxex2RjKx+lPUFUnUUjdRTgQ9Zdl6qT372QkNT
	bF361MNQrvwEEtzj3U6iS7RoSHriJIhYPUK7bySJ4eDATi2xfVRK4PdlbrlRJn2sLK53HVQuniJ
	bhVaPvFRoyZkW6Qs2Juq9oYv4
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892;
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:45 -0800 (PST)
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
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100448_332570_C682663B 
X-CRM114-Status: UNSURE (   8.85  )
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

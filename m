Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4977606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rg9RXrLb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LyKt3Sv6xvjBuz3SXt18yQ9ruvufpFglyVmCfuAfUmw=; b=rg9RXrLbKaQKhfeef7jsIyOU86
	gkx49YHAzByU/hzxPEpSwSGK4YVQsC/bqpvDJPNGIMYvE38xtxSjL9Hbxhp1eOsO+BEIrlp/gQrNM
	itiGLxcya8EGB1Oy43lyucjlsC08kZFmNkUSj8t5xCh1KCBMYoLmnlFlNNrHCEH6UMfkOtLgFbydb
	SXggoHVLigoeLFuu4UN2dlR+460y3Ihcde9gqTObpawt+VSARimOKiNpwZ8ikDjJUgVviWJj3omad
	4K55vYPQoaWBcaNAlCvgJJFxtg/+l2TiviZ7jxS3UsZC6whIRvwDSAEes5VNJT2jK+8MlahI7FFUo
	PiQv2yTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEN-0000000BkMg-2Sf8;
	Tue, 15 Dec 2026 22:42:47 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEG-0000000BkH9-1WsB
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:42:41 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so13046265e9.1
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:42:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374558; x=1797979358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTQH4LQSNR5L1IPafW1zmjvsgKxAR5iakANS/WFl9L4=;
        b=B1ovJFTc//ALpc+K7Trt4h3wQvIDBqjQoR+wQEbtYlyJjV/idLAQJxCrPzUr43BLvm
         144F83QfTHCSGxSBeISQG9P7Y97Yiq2HlyqJKvy3dOhRAIVKOIuMw4gWZ/DP3STaph3P
         yMZNgEGUNIMDV19SFHeU9K8kmfKAn7yPI0CwUH1FvXcmPtAQ7Wmqn5bN+v4o456YvZ0d
         MeHLoXkQILml3uxvBRH5yXcsvDC+uiok/JiGXahmxcUlVC4NKQk9x2gPC42VCPmPRIYA
         Cm7jCSuo7UdsjgVo0JbDOPGIMlw8g/Wo9gTTyz+CuHsCFFUm7Tla9A3ES2SQlfRjtKV0
         obUQ==
X-Forwarded-Encrypted: i=1; AL+hErFqthS7cS+jUXXISPQqXSsUsfwixY8WVrxQVZnAllbOQOvb2yKOyOejXxtoa9+qFnEy08S+946ON9Q2l4do@lists.infradead.org
X-Gm-Message-State: AB4q+uHmuE2SPn7n+3YvUMrnn3N6Gb8Nocq4EbSJREjD2f89sREwaOTP
	6qubx0Dmm4zZhaejHqc0/i83o8fPCNG+dOt17QJCxsCWP6ptmVq30Z4e
X-Gm-Gg: AZFdTZcD1IYiulnn4Q0rXPVlhOoFvv3GM7Nv7BFfYv2RrZXKC5ZoZ6mJCELoS9zz2Dk
	OBZ2wwDQLl3lceb9vpvaPz1nJ+t0ednNN2syrh7mzrNyyyqGFR5Vdxz2DeJHHD3ClMtvLAyoTRe
	0HZ/7kZP00UDqfQ9a+ugbSEwK1cYBHx+vfqqDfFnZFwSwpQt5toDUyCxZYL9bCijjhmcKUTSBX3
	EQr3Hw3qUrwdYaOReKoH4ByuIF6nvJ60Sb0lsVei3+fvLGc7njFwBbNUXjc202cDBEWkRW3uwM+
	nTIFhe11b6aRQE+7S5xZCJzR+/c+6hA8pA7Qj04l+xmirGU1nF+myBaVQwndflK7lPe5ha13sbb
	LiHlZ5Uadrgk0jYe0wZhSL/l4sxyHlTi3cgDY9/aBm13OxVzhxj0s6BB8xzME4uTWSDSUUbtTiI
	2HaiXYiSBU56XMbRyoDlIoJIOIFhbYCFbzWYfI5zD1I1qXNVHQ6rqsuxXUr2abfDVoBj3R4nguq
	w1yeqxkFU7jlmzwwBrTFUkXUWOZG0Cx4+0yy/7XMKOODlMVpopJaF0D4uuPKUx49YGqUsuj2K9Q
	RlHbNo3zvC95TnfiPGaUzJh5xUZPNxsCI6w8zxitYwTwwqKAMvlSvFHieCjuKigZKlcLXA1NHSk
	PPS/uvIRDWbrj+3ZaxyTPPspc
X-Received: by 2002:a05:600c:3f16:b0:4bd:8192:6e4c with SMTP id 5b1f17b1804b1-4bd936b2565mr7626425e9.13.1797374558534;
        Tue, 15 Dec 2026 14:42:38 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:37 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/2] pmdomain: amlogic: fix the parent of the T7 Mali shader core domains
Date: Tue, 15 Dec 2026 22:42:32 +0000
Message-ID: <20261215224233.292859-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224233.292859-1-tanure@linux.com>
References: <20261215224233.292859-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144240_418892_0AC1C086 
X-CRM114-Status: GOOD (  10.81  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The four Mali shader core domains of the T7 have the NNA top domain
as parent, but the Amlogic vendor kernel puts them under the Mali top
domain. A user of a shader core domain would power up the NNA top
domain instead, and the Mali top domain could turn off under it.

No device tree node uses these domains yet: the Mali node only uses
the Mali top domain.

Fixes: ca75e4b214c6 ("pmdomain: amlogic: Add support for T7 power domains controller")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..06603a72af1e 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -356,10 +356,10 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_SDIO_A,	0),
 	SEC_PD(T7_SDIO_B,	0),
 	SEC_PD(T7_EMMC,		0),
-	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_NNA_TOP_ID),
-	TOP_PD(T7_MALI_SC3,	0, PWRC_T7_NNA_TOP_ID),
+	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_MALI_TOP_ID),
+	TOP_PD(T7_MALI_SC3,	0, PWRC_T7_MALI_TOP_ID),
 	SEC_PD(T7_MALI_TOP,	0),
 	TOP_PD(T7_NNA_CORE0,	0, PWRC_T7_NNA_TOP_ID),
 	TOP_PD(T7_NNA_CORE1,	0, PWRC_T7_NNA_TOP_ID),
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

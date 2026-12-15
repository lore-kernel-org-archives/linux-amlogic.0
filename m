Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36185606A322
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oj+5uIO7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T2jOX5IDfChR9maFtGgo+g9ytqItaxBH1+s0nSzjAtM=; b=oj+5uIO7nQpR5J1uOfvlW2ccBO
	zsUjNPrMrgvXWrVSFD2OwqS3LTfEAsob+7bxkQQZviOCrfQgQi9heAkDg47YxT7gJE39p8cLv+1dr
	/m8MgLV0frrYGXmxqri0jotVvtHZrPNRcWyiaUhGf3AdyuelKiPAeiZp67mwIPrwwwrh8+mTQVVuJ
	93aIzAIs497llx+74pOQlpWxC1QePJVdJwmPUtaT+Hvz0gQcdEIZkJnB68K8TOgVN70sx3YU/6MMH
	FAtgeuVnBAJSFY5cmoyC+/kQ9D82MsFN6hjnEuXGiuczcAV9JEhMLW4r06gXrZGjEMZy4To0aaOSU
	6uvBM4wQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbET-0000000BkQV-3WPq;
	Tue, 15 Dec 2026 22:42:53 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEH-0000000BkIV-3pgG
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:42:43 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1074457f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:42:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374560; x=1797979360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hHG09ytf0/aVOqKN8OMzCNgEiod6raaqnnbjvwQWMk4=;
        b=AaEHjHqYtS1aGU2UL+BSLeHUhomd5Y79tqaiPHZWKTC2+ldu2AMzIAU0JIXriYL1Md
         RZurG+cD2rKboTu69jyoV6xE5JFeQbjggOL2X0eN+dOQPKAYRZam+TLTRilY4hWZybZ/
         sPUPW3onaydTEaWy2bXUjnI4lBTbRWuFYYQk7Q6OddFy3PaS4C2+1e8szIK6Ie4HeMMo
         KYszS0Jta/y2uE9BHJocP0fKe3D1E+HuHi28CR+QIS+4h8DuSNfFsGs2HomJnoixZWHj
         g5fr7JuerLgTG6qssGXWFVLoFCegK0PJhIWed7biZnOOA+sOzMtxF4EnO9FOvm1OdljM
         CIcg==
X-Forwarded-Encrypted: i=1; AL+hErFKU+zZ7QeDPYnc+aGJQvm5Vg2iuX529L/BBiZv5A+BBCgb51Kmfw7Ley91acHLYrzUUgHDQujn591bRAcP@lists.infradead.org
X-Gm-Message-State: AB4q+uEbRcneioc9z7o+WNBw70Y9vn5RmN5UrbcoHLM5OdbNZgvgqV6Y
	o2ylX+2rKx/qItbAYXOE0wk3UTtqbM4rAtneM52unlgivaZxrfwgULXh
X-Gm-Gg: AZFdTZeuBjubAuuNVCWNSpk1f3vS1KE9jiOoti1XTFaPGP7XCvKPfzCK7JKoP2SXOIG
	wQ2gzK8KBkoWOj9k16pwtGK6xwAZn8muP69EodBJbwq9DWTdBGvooRWj5uvc1GSf8O+sSafSJy2
	dLFs3litn2JvRI6ZsUX813I4C9StISJVBkppbZFEEoLNkJZmoWgTr/6FVSwHk6UaXnR3zvTAI0q
	etqq2I4DLIQ0RwsmDqQkR58S7BQfLy+Pk1oGWl642WKeaAytiqSJm9K2j4HvYXXdd32fYyOjUPz
	xt+YM3P/UcjXulrSq2eDd5JhH5b5jxGMnvvGtMkViuL/Uo4Sb3CtP0vubQFz1KvKN7ggZveq8Vd
	8YrrA6MW50kDIozOm7Wov/Y2NbsXR4cF63TMWGLLmp8ii/5tDhqGB11VPCN2kLd6623pDj7n41u
	pBm2X7Ay0wAufYvcEy0O7DbIB2fjSuI8OyJBtliFUUyDFz+QyW0ljMqzOGWSkH6mI2pkfI8d35+
	y75uRlmepLNmkV+YmoPcz/B7ICaYm995NpPXoXZvolcS+hKftJYVtBEoGqNAYfK+IprhI5R0eZl
	i6C2wByNw5QXk/xxnv+WMFPZ+sgifFLhDRBBZDGZEPBEbO+zX+oycaq1SK1EFLrxkJ7QxQPtNlw
	eROhY7OWJOXV2ApBbTAsDmg7E
X-Received: by 2002:a05:6000:4914:b0:4e9:94b2:7bf2 with SMTP id ffacd0b85a97d-4ea7ff10bb1mr468534f8f.35.1797374559982;
        Tue, 15 Dec 2026 14:42:39 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:39 -0800 (PST)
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
Subject: [PATCH 2/2] pmdomain: amlogic: t7: keep the eMMC and SDIO domains on
Date: Tue, 15 Dec 2026 22:42:33 +0000
Message-ID: <20261215224233.292859-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224233.292859-1-tanure@linux.com>
References: <20261215224233.292859-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144241_966799_36F4CAEE 
X-CRM114-Status: GOOD (  10.83  )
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

System suspend switches off the power domains of the eMMC, SD and SDIO
controllers. When the firmware switches the eMMC domain on again at
resume, the controller does not answer on the bus: the first register
read never completes and the whole system stops. The vendor kernel
keeps these three domains always on.

Fixes: ca75e4b214c6 ("pmdomain: amlogic: Add support for T7 power domains controller")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 06603a72af1e..8fd07f63a9e5 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -353,9 +353,9 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_MIPI_ISP,	0),
 	TOP_PD(T7_GDC,		0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DEWARP,	0, PWRC_T7_NIC3_ID),
-	SEC_PD(T7_SDIO_A,	0),
-	SEC_PD(T7_SDIO_B,	0),
-	SEC_PD(T7_EMMC,		0),
+	SEC_PD(T7_SDIO_A,	GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(T7_SDIO_B,	GENPD_FLAG_ALWAYS_ON),
+	SEC_PD(T7_EMMC,		GENPD_FLAG_ALWAYS_ON),
 	TOP_PD(T7_MALI_SC0,	0, PWRC_T7_MALI_TOP_ID),
 	TOP_PD(T7_MALI_SC1,	0, PWRC_T7_MALI_TOP_ID),
 	TOP_PD(T7_MALI_SC2,	0, PWRC_T7_MALI_TOP_ID),
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

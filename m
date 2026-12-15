Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88EE1606A32C
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:42:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WvtloA30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6YqNlaSWhp1DNfnKfNUnfKhq5OgCoJUISc5ZDctujEM=; b=WvtloA30DuLvD2FP9Zbmc8/bYv
	y8NsofkV63fpFbXdgP7Hf2ZGU2GKTS1czqsmzCi9lKn5ouIekmhuKLKiQgdoQfojpCOHsp80Ww4pS
	ueVsgVoimYOqGb8zSwgREy4atCbhJJUI6z08FNUIcpfB8ZSmnUvy0znL+INhXLVlNyD/L9ZFtsC0s
	xEyc6V/1lsjuKsp7R8anQBWsPDnGMpKMFCrMu6N8uuen32m25VTqABylLh5PQDthf5YZ9Ed8EQ100
	WZd8dE7PAvaTSINyfR7FC3hqJfiyESpyGnKQCpBk5CcQyAHHYQvOylQHN+vzuWBaLA+Mxkpp5AJPx
	SbanSwGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEG-0000000BkHb-1iu9;
	Tue, 15 Dec 2026 22:42:40 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbEE-0000000BkGh-0Y2x
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:42:39 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so11874155e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:42:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374556; x=1797979356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kKul4c3LHxGtdDJwbF4gerO2O5FWNmZAG0W2fDxuinY=;
        b=x4vCrPPyC2g1DyLUfoBbsweLrDpPVCPKnpqZK1PloF2e87YGPXv59w36N6dlnnThwB
         DG1zozzMOijCqkiNc7/8hth1V9X1jHZW4z5KbbQ2EIgAa5mICvPR3JnbTsVycWh0dUyd
         mT3y/NLmbRM8AhnBCAuUIieTQLWyVbztcZOw+CwGUaG+7OZREpwMO60TwswH3jBEHaez
         L+QsQPUYpW/6mjSGYtpiBvyc9i/VMLDTl+gr7CtiP6Cm+sfrSDpMUEOfzn5ZRhUeKEzy
         zeqWNoPbD2DiPiIa6/P11rmXjCj+cHNvBEMjxISuLpnwJ3qdwL9wYvsaRr7dEk1vBcp3
         3EUg==
X-Forwarded-Encrypted: i=1; AL+hErF4Q7PcYzzWgyUI0isXWrA/dUvukVRe5qt/aO3Sh1kC0NFu+8LHJYFuKNgfbh47jC+MsVYnYCVPQ91/sZqL@lists.infradead.org
X-Gm-Message-State: AB4q+uE3kwqpl9wIQQ39suOWhlGT35PelBZ6idHiSM3n1rYKyR59oe2Y
	TWnlfyCK8I5mR2Lpa26fXvVLK8oytVkoN0+gs/guKRCvQz3VyCf6vIT8
X-Gm-Gg: AZFdTZe2lxhROJROW9fhef8fUwlt6PJxiK61W8+zPfSk4BxCpAemnQGmjPprhhuo6Wv
	LhDLhiojxQ54xFBv+x6mKLXKF/UA6LjpPdmg1ghnZdEcGdTJYiAfj3vDU8KxgyoqBSRet/y+uKv
	leJ9487P45OOoYb7gCf/PgEaGYxI89CudM13rssXVa0sCDwMIpvcejtOHRBcurXMEKVGrR0eMKN
	D+yZu5sKJ9FlqF+1K4bdELUXhzd4VS5Zwjuv1gOsrp4kaUgsNCWET1wshWTsPtBDPUMqzMx4U2j
	SA7H5wjUT4/B42Avj9nAX9F/bjU3ZEfJX8fUL6biQxaW5Mh6UuqbzorpZg3spf9D7kBofSxOwps
	sjmkxSnZ/D540Q6jsM9d1QeXI2LvVIyaITAL0V3g7nbvMP+r7LFmJCEbSLXRdh3pMaa6EjkZ7EN
	IdlW1hJlmI8j3T7PMeCmYnQSFuzT/vf+v2vp7KvC/BFyRBhRhaGxj7/c8bRuJ4okdsKby4ii/Li
	J0QHVnCVQnDX8ylJRWUDqgK/QhYZz8m5EIqW9eVwy0a4zdoljrW4B902375puvLWx3DBsm6Kh/V
	9qJ7fA/BBHSmvd09eeGvIkJZcbunLemM10KyPZ7abn/EAK3w7oeCqrSriNUko25726lhwf/IDV+
	pC0KcfBc0YJULcc/SjtWLcpCY
X-Received: by 2002:a05:600c:620b:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bd9324d786mr8642115e9.0.1797374556336;
        Tue, 15 Dec 2026 14:42:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm1268252f8f.20.2026.12.15.14.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:42:35 -0800 (PST)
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
Subject: [PATCH 0/2] pmdomain: amlogic: two fixes for the T7 power domains
Date: Tue, 15 Dec 2026 22:42:31 +0000
Message-ID: <20261215224233.292859-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144238_170834_3288BED0 
X-CRM114-Status: UNSURE (   8.31  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for the T7 entries of the secure power domain driver.

Patch 1 moves the four Mali shader core domains under the Mali top
domain, where the Amlogic vendor kernel puts them. Today they hang
under the NNA top domain. No device tree uses these domains yet.

Patch 2 keeps the eMMC, SD and SDIO domains always on, as the vendor
kernel does. When system suspend switches them off, the firmware
switches the eMMC domain on again at resume, but the controller does
not answer on the bus: the first register read never completes and
the whole board stops. A driver resume step cannot fix this.

Tested on the Khadas VIM4 with pm_test=platform, which runs every
driver suspend step, including genpd switching the domains off. With
patch 2 the board resumes and the eMMC, SD and SDIO hosts stay bound
without errors; without it the board stops at the first eMMC register
read after resume.

Lucas Tanure (2):
  pmdomain: amlogic: fix the parent of the T7 Mali shader core domains
  pmdomain: amlogic: t7: keep the eMMC and SDIO domains on

 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

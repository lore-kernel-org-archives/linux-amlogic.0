Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D83606A331
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 12:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOpU328/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MLpCJtrJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=bgdGvDdRHxzk7sjmk0F+bWQo5RxvuuCTLaintimO3cQ=; b=KOpU328/btKZOP6k/3OgjI790t
	a6UNGdEcat94RM3WaZSIK1Y3fjx9CiREXmzC8uhZVU7Jud7yiHeWqnCk4xR7K2oIAWjIfDmCBIbpk
	8dNmDZq/Vx9VDN5biVUeHVRImDfn3LfX9FMvyCdEJqoWHsPSTIOvgGUiteBzGLKhTU8543uE5rZD1
	/x6vdareuth/HzF5kRaTtzwl7/5Vk/TvibAbjFbP1plbhoBgfUOFiavXALZI2fY2g3MgVbhIln1HQ
	eqs0TI5+1/sCmK7jqxCvgFAY2ZwIivkNGTDD9qhcFN0SExHHc4Nr7jc4F5XO1NC/P0Naib/UYAaTh
	bcMgspkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1L-00000007mKS-1kil;
	Tue, 01 Dec 2026 12:31:44 +0000
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYN1G-00000007mHj-2Rb7
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 12:31:42 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f03eeda984so63425115ad.2
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 04:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128297; x=1796733097; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=;
        b=MLpCJtrJyjqnSQzsa+uWPb1kWcZX+bcLJOk/+j6QgQAIg5O0M1rUy2S91pt7VdTLU8
         5jP0nXeVfnxDMm1zxbb0sn/OISMvUrXXw2097qR2wlUiiN5UwbnykiSHWDSdggJgB6nL
         JjgfSZAyB8C9VovjXjnvvUqDzfde2IUtmuI8EXpUyGx2cnv0oEoLEvsmsWv40WJGz9kg
         X2qbq3tMaJQn4uXZzmiEHc33lCJvVE/clZ5UtdOt6A4kv15Yldi7EdywzVhLto1kr6R7
         36y50/R13edxMc8+s9XeO5w0V5RXEJMs3JEDq34Cgw4BCfpbfEvt5jQ5OnvOS+zji01v
         3S9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128297; x=1796733097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=odhQ9LMVIfcy+XMIoxx7lHLsjYYPpvyvjNE1KV2YQZI=;
        b=YsawMcs/5UM5QI3oi+8P9ph3Vaz8wClBxfbdNtyVLRAs0YADw5kyI5VkCSyQz2wQ6Z
         xvuFDEUU1aVIUbY4GhD1LD3DcGzqkAChZORaLHQ5xTwwAWzVCpaUX4M16SgrD9i5Dcv1
         ThFlC3Nc4A/ZD7TxBitZZEDIXLgZbFstGKKLSieQ4au0CaNRv5eQLFAHrK7wzdqyOTuk
         XoB4oBH8V43B+kAJ9+EEhZDg0fClEGqxRABzPfBY8bSNOxSsUU/24NIvsqC56J7Ku8+w
         BuoK49HFPPURnburIQRyi6Xy02nLhWBA5nVu50VZLl1nq7D7qnX9FJplJB/prdZtjnXf
         pE0A==
X-Forwarded-Encrypted: i=1; AL+hErEW2/+LuKwBrxA+z/zIGyC5IfjOZgP15e+Qr8l5YvvIsP6ubYnhLqvXyi7LK7nsttdImZ75m3/lYMwz0jfS@lists.infradead.org
X-Gm-Message-State: APuU4Z80XhOGb5/nPO/BhD1PdFFaJcL+Yq6cKbP0XudwcyaH1PjsTb0X
	GerPjZCq3FphqhHasl90XK8LwlpF0oahm657KSjHJrCgQKClnAgYFJxM
X-Gm-Gg: AZFdTZfw9FZcNlA0q8e24j0CnnxceJCZw+QoVlmGsOxxnhadu4aSjD0XhDKttomn5uu
	oTtSJ/i3Am2Zu3xKXh+HUmFGU2gbYt7YZhWC1iqObfdSrZS4HrU5UWgPVjIy8xOb1L8UgMWd84L
	gn/TKa41CgrWuA+2toTpqHjxnrcgksJyidfwEwYOGyiBBXwP1GUGNtFK5AKxX8qEf7HhOdpt+ta
	RR5BKeOj0I4Sb1Mt8fUdLowL+Ho+7pzHgnRzIb0NwAIuW/ZOvYprD6TgJcSOj/kdyjn++dzOdg5
	YMsi8pRNJnyIIigaojXlNAJgKNrY5MjW7SVNzCf0lgnDh7knjuySpawTiAw304MfUqMFGBXyR6X
	CiquHSSwkX/h1zuuRRZhRKwzQruFxKrqIGMc6q2skVknRGqCSyTavaXSeTH7BSaUnOyPxKGLAi6
	624cDhEZX3xCZxQG6szlsfUa1L0HOX748w2IlTrteqkqTIKUzM8q72qAMNl9zXt6fBx6cbigjW0
	hb38LcKZ8lC1m1ySodFKQd5E8Bagc/MM5pbZ8V28Pc2C/jKbVVLgxpIwjkbTHy7fGX0B0gTTW8Q
	CZL4k63bt5IlVuZcR88Fnp4VTTarxOsNha9UFHE6aALfrvd79qFWfs9b3YVmGgdcFkFbp5c0
X-Received: by 2002:a17:903:19cb:b0:2ed:2c40:6273 with SMTP id d9443c01a7336-2f03f1c08c5mr383945065ad.40.1796128297057;
        Tue, 01 Dec 2026 04:31:37 -0800 (PST)
Received: from WIN-EMAETCAKUL0 ([101.94.236.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f099a4d875sm141489255ad.37.2026.12.01.04.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:31:36 -0800 (PST)
From: ZHENPENG YUAN <yuanzhenpeng210@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] mmc: meson-mx-sdhc: fix DMA error handling and add bounce buffer
Date: Tue,  1 Dec 2026 20:31:28 +0800
Message-ID: <20261201123130.814-1-yuanzhenpeng210@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_043138_625323_B555C5BE 
X-CRM114-Status: GOOD (  13.68  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ulf, Martin, and all,

First, please accept my apologies for the long delay in following up on
this thread -- some personal matters kept me from getting back to this
sooner.

This v2 series follows up on the RFC discussion [1] and addresses all
the issues raised there, including Ulf's request to see an updated patch
[2] and the critical bug flagged during RFC review [3]:

1. Fix DMA completion, error reporting, and retry handling (Patch 1/2)

   During RFC review, Sashiko flagged [3] that
   meson_mx_sdhc_irq_thread() only checked !data->error without checking
   !cmd->error before accounting bytes_xfered (and, in the RFC, copying
   from the bounce buffer). That same bug exists in the upstream driver
   since its introduction: a command error can report a full transfer
   length, and a data error can skip dma_unmap_sg().

   Patch 1/2 separates this into a standalone fix ahead of the bounce
   buffer change so it can be applied and backported independently. It
   clears bytes_xfered on each attempt, checks controller readiness
   before programming a command and propagates poll failures, unmaps DMA
   for every data request, accounts bytes_xfered only when both cmd and
   data succeed, and keeps DMA mapping errors local to the request.

2. Add 128 KiB multi-segment DMA bounce buffer (Patch 2/2)

   In response to Martin's question in [1], the comparison reported in
   [4] confirmed that MMC_CAP2_MERGE_CAPABLE alone does not help on
   Meson8b (Xunlei OneCloud): dma_get_merge_boundary() returns 0,
   host->can_dma_map_merge remains 0, and max_segments stays at 1
   (13.05 MiB/s vs 13.11 MiB/s baseline, compared to 69.43 MiB/s with
   the 128 KiB bounce buffer for 1 MiB sequential reads).

   Patch 2/2 updates the bounce buffer implementation since the RFC:
   - Selects direct DMA vs bounce buffering based on data->sg_len == 1.
   - Allocates the 128 KiB bounce buffer via devm_get_free_pages() and
     falls back to single-segment requests if allocation fails.
   - Keeps the tested 128 KiB transfer size and bounds
     mmc->max_blk_count so block-mode SDIO requests fit as well.

Disclosure and testing status:
- Codex assisted with refactoring the v2 patches and changelogs.
- The OneCloud throughput numbers were measured on the earlier RFC
  bounce-buffer prototype. This rebased v2 series against mmc/next
  (7aa13b7bc3a4) has not yet been compiled or tested on hardware.

[1] https://lore.kernel.org/linux-mmc/CAFBinCBo0C=KABcg5ueDTRSJhF9vmWnPwYHbaMGTOYppOsabwA@mail.gmail.com/T/#t
[2] https://lore.kernel.org/r/CAPx+jO_oAnJFY9hodP6gxPCD2ch0=+0MNXkKoJXz=3OzeAq+iQ@mail.gmail.com
[3] https://lore.kernel.org/r/sashiko-outbox-192112@kernel.org
[4] https://lore.kernel.org/r/CAEDN0nBEK5PvkV-eC11XHYG04Occgs6o9_9K67OZn+xtkh68yQ@mail.gmail.com

ZHENPENG YUAN (2):
  mmc: meson-mx-sdhc: complete failed DMA requests with zero bytes
  mmc: meson-mx-sdhc: bounce multi-segment DMA requests

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 155 ++++++++++++++++++---------
 1 file changed, 107 insertions(+), 48 deletions(-)


base-commit: 7aa13b7bc3a4d1efc0cbe3d24233db2c033cbf01
-- 
2.54.0.windows.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

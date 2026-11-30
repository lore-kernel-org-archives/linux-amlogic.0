Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F81606A332
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 22:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y8Ri1uii;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WSL9wXUR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=jr5pbfD0Fz8DzXtAo2tiOz4NXaU5Sr8mb07ySD348Ak=; b=Y8Ri1uii6a2JyVgKhOT+2lbJxZ
	+8+pyXJjRku+ymuVmh0ccELgyMbZ7OuhByd+nVEo4+v9QecDYGLFKzya9CgdU/ftt+WorC3vvKih8
	MvWM3R+pHJNTNdKNaa727R5BW+EQYjZyDzswuzaU2L+rP0LMZen8/pnV2dT1m2D8ksGXq9d+2KWnm
	SARtoKPHtlk/I8WhoaMlgpMatdGfPKOCAfx5FiXBvADuyqVhpNG1GrTwXdh3zjkY5+7S7483G0emd
	6XGSecRco66ffm3DAC9AN1aVPPXp0U3LzMXejwnq0SqOndgUFmZZTT/ON5Fy+9OKJWG1hG1ZgfaQS
	6w3QPLHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAGU-000000060ag-17hb;
	Mon, 30 Nov 2026 22:54:30 +0000
Received: from mail-dy1-x1348.google.com ([2607:f8b0:4864:20::1348])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYAGR-000000060Yf-2pmx
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 22:54:28 +0000
Received: by mail-dy1-x1348.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso12974019eec.1
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 14:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079266; x=1796684066; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
        b=WSL9wXURn5xhISlraS373q3/LnBi36+lx7ALiAPhDhMUsiMB0Zn+Xm0mSH6O07jOUG
         ce1TyPHoDA3cBHWlyR3QBYjzstQzRQe1rSnxDzaR75KrSMEVhX3dJnxTc0zQ3YKGEYb1
         LShqxuv3jsvKjHZZ3OjW8qbUNtzBcJNbPOs2ufnU4rK0l5NeXu1g+NU0C7YQdO5zRcM5
         5QDjIrgyoRGfEgKzp1y36bM0CN0ymoIn/9B5L+qCIdOznYFajv8DaF6h8GgGJGGnSIBH
         jP8gjuAuoeX6eG+uOo0IbRwdiK7jznk2FUZRjv3XK89u2YzBFgeId1SIHdBNMWfJLsiJ
         HG+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079266; x=1796684066;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p6PZj0/fexStXE2mPzXGqcWJ3jsYN+J7Y834payVjGI=;
        b=ApK7MnCX1V4HuAqrnEf4N9UBApjdyvndfAuRX+j29RyKAv4Ctqz1/iLUl3FUZOcyO6
         PigrBzPLybS/mSFJ+ZexvTS+xyEdabTM10wx6/i9pF6pb7+QgUxmFRMY9r2t2/NO1I7Q
         5P8x34xX8GAJgUcyZG65fOR0qGJAhRwNyHK/xQv/ayIiqey9J7SvB/yxJ+tLO0VjEuuD
         b0xatdhc7fESRsy97mGKqoWRsZyhiIUIRni6TKcQVbMwl0ZTsWi+kt+bNKFrvhIh/vX5
         ICj2gl3gwjanAFQEkytVWAHVuu292beFtAPc67DBcmngkpIQ9HGnDUw+TNJST+e3Yt4/
         HsXA==
X-Forwarded-Encrypted: i=1; AL+hErHYVITl/6ljlCPokvA4v8q8M/qn5twseqfEKLxd5xeSHV71oLjIeZ/sPXG34gj5AE7LMplX/vExxGHZGp/N@lists.infradead.org
X-Gm-Message-State: APuU4Z8glQOeieGNpptqkccZkRKK14txZjJfZ2kQ083QiSGGfEttkFzL
	TPiyQxrrhfa9EH6kn39lX+YlLe6R65ifzt38giNNJlS6MPUQ3Y11ccW0HDXKBHvVB3mN3INlLMY
	KLpglKd2cdA==
X-Received: from dyaw26-n1.prod.google.com ([2002:a05:693c:415a:10b0:359:a8c8:38e2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:6188:10b0:386:9ba8:2864
 with SMTP id 5a478bee46e88-3869ba82acfmr27930297eec.0.1796079265624; Mon, 30
 Nov 2026 14:54:25 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:09 -0800
In-Reply-To: <20261130225410.98349-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-6-irogers@google.com>
Subject: [PATCH 5/5] watchdog: meson_gxbb_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_145427_763755_B9F97E55 
X-CRM114-Status: UNSURE (   9.63  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in meson_gxbb_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 683fa50f0e18 ("watchdog: Add Meson GXBB Watchdog Driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/meson_gxbb_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/meson_gxbb_wdt.c b/drivers/watchdog/meson_gxbb_wdt.c
index a88fe8cbeef5..7ee8632eba36 100644
--- a/drivers/watchdog/meson_gxbb_wdt.c
+++ b/drivers/watchdog/meson_gxbb_wdt.c
@@ -108,6 +108,7 @@ static unsigned int meson_gxbb_wdt_get_timeleft(struct watchdog_device *wdt_dev)
 }
 
 static const struct watchdog_ops meson_gxbb_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = meson_gxbb_wdt_start,
 	.stop = meson_gxbb_wdt_stop,
 	.ping = meson_gxbb_wdt_ping,
-- 
2.56.1.839.g22a8290db9-goog


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25653608EBE8
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dVkvrFqb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V1aTyvsatnm5lWCwSRj63fCfboOGnRjDRY4nrZ/kduo=; b=dVkvrFqb/rWxWr0T3hJI2K2LQK
	X0+lBGEkZkJS9S7k6p8LlPIYbfeODxi4/qzdOI9n2shBMvWijAMu61xfoM6G3/Y7ZfNHuCi7e4ZlD
	IOb+PnBNRGLmBnCaghLBss//nVNhCGPmSJZbKhzyFxQMmVSo/l3wDFfs5RTloZCMK3af389Mezz7w
	wujyCahBjhSsrsJGtvfpyiU6Ium49TNZ8P0DwRBq/hGFTf3efO+HJRYdAm3UVmWdu2WxD6Q5f5zpK
	VSGWHxsqLF42tfHA3iZkPXtQFARgdiz4vEhSuBOdfbDYG1xL29Xmhkk+ghEa7idFuAE7s/kruDObr
	fGBLKWaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWQ-00000008qLC-2G3Q;
	Mon, 21 Dec 2026 17:50:06 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWM-00000008qGQ-2IOr
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:05 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so82935e9.3
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 09:50:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875400; x=1798480200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu3VvqWouPow698hFmdoyXlhE/cbTwXF9kJ8gNJk8p8=;
        b=CKND9d0UUcl+x2WK2MJOb17cwcxdllwvsD+noYibQ9KKA4s45gk7DLn72uHWuiCAAt
         w9eHpwEvyESLvheKdgGUldW4ZUBeuFqXbPMJqmh/L2IMhRVBE7cGrIRFJ8uzBCr2OsWg
         REnnAlOEYtpxRV1ePPcpbQrg41/uE80nlvIf+y6+e6HlDQqFs+P1WxUlpy7nayyrWtso
         1Cs1xt8mlAQ52OV0qKxguqsVrQfzJDX+ItdNYVSJPjpRulcQ7ss21w7QP7bmx2ZG0YNM
         Z6Fm7NkH84/t8TGD8PZ+m4M4g71n1POV7T2SHXLsj8oMjkbRb+m9oeI+LzFB0wJKUZXb
         6u6w==
X-Forwarded-Encrypted: i=1; AL+hErH3Ul315nUiXjvMDS0FT/vpKFaILcK3XSEphduv3+TKjY35D6fI9ZX/wvqZYN0+J6a53PV5UjiYE4UqDCkM@lists.infradead.org
X-Gm-Message-State: AB4q+uFuE9VO1TalGq3Hs2v5NGsfZsvoWd4d8ZS23VN11IWddCHTl6/0
	d8Sdyr9RosbGajOyNKEMXMb+YBoxmHb7A8udOkUyKP6jNTMc3OFS00zv
X-Gm-Gg: AZFdTZcpVel3/ZO6dPk20CldeE73zDLLKlVdlR5k5/WlsKV8wfWeULyDNps5fsNAX7u
	WxApql79LyUnCFGmBoFV36tUG7zD4df2vtX2PdHwojzc6916j//CFyskAjNRAQa+K4fgjjgeuoq
	xElWgbYpajBq8PQ+4fyB/nvMvI0OT0U6F/JbMGfQw3BiLI84/Hq61VsrO6uGTnzj4kUZfKVQ7MW
	Capo22UQbZvCks6AXHxkPGuNqjZkyLqU342P/nREC2Aapjr8I+qyvUu+87NnA9o/Tk8R/jqB15A
	b65rlVKeS+9vU6PYqPd9UDjdU93Z1r46aLbdVgQvBCDw75IhYKVYQESZLG/fzV6F5UPABMq2mOo
	7i3foi4r36l+T2QxezmYngfFDz1icHLOmgD5gWEeNBJEIGw/Ypd8Wj1NsDuXmZinw9rZ/jSqjRi
	C85TgOWaWRE21zgRQMlgKCxq8ErfC67oc164BCewL3iSW6dyGQfXIsEzI4Z6oTFFO5mymdt9GvY
	xwzCmx8lkrVLjryiNw7TiCqaPPG1Qg8N0cIEuSVr9aeAGHlXttCa3sZOuZDVbSGCTpHnUGHremo
	t8Knvcv8KHlwf+u9LyuoHiW9Y1S2Njx69XpleJpwi9BLRuSoB5TqDIMp9TYDQ2quHjLtgz5A+TG
	s1e0hiwu3SrQojM1aBLkiqQCegDTXqouYQ50j2FpvOZ691Ty8h+BlcrV7yf0WLdnWxqE=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdb2552adamr139396045e9.13.1797875400574;
        Mon, 21 Dec 2026 09:50:00 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:49:59 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:55 +0000
Message-ID: <20261221174958.478862-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095002_592059_BE1B6F14 
X-CRM114-Status: UNSURE (   6.47  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Amlogic T7 has a Mali-G52 GPU, like the G12A. Panfrost runs it
with the G12A power-up sequence, so the T7 compatible falls back to
the G12A one, and no driver change is needed.

Tested on a Khadas VIM4 on next-20261215, with the T7 display RFC [1]
and the PWM clock fix [2], as the GPU supply is a PWM regulator.
Panfrost probes, and devfreq gets the same clock parents and rates as
in v1.

Changes in v2:
- 1/3: add the Acked-by from Conor.
- 2/3: use rounded OPP frequencies, as the cpufreq tables do (Chuan
  Liu).
- Link to v1: https://lore.kernel.org/all/20261215103611.49320-1-tanure@linux.com/

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../bindings/gpu/arm,mali-bifrost.yaml        |  4 ++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  5 ++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 64 +++++++++++++++++++
 3 files changed, 73 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

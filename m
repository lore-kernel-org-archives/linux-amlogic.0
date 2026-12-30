Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF01606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kov37hXU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BMhpDcpq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ud64SQkgWoq56E3QBqdvYafhEdutOdUdKK6g9074gbI=; b=Kov37hXUBSPqmGPP6hlgHZFbfS
	pbbGXdFfG1D5vQGnw3O4/uplRrNLUdTafHI9vS6t7aTy0vwM3vt83LOE4Y0bOQMI+0en85tyGjz+o
	2Vr2m+FvSJMDF6ijTWIsCiKmcA3NUoBFN5fak0SAkDs9ABAcIVhKXVOP3snXh8hGk8Vm6wgOsWbl3
	geXj3Pe3GV6GNuKu9D4ZRr3A7flcucjcHRh/GCJUxDn+UBCIOnh54RTcym5I7wr2xH2hhn8StEz+7
	Pjih5FM5VGDRG7LqPLcYCt1UouELZJ6LruJiKn0JHtUZUVO5wU30WmKSHs9wfMllzyV4ze+oz+q83
	G93t3DPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2E7-00000006XEV-48kP;
	Wed, 30 Dec 2026 22:33:00 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CV-00000006VA0-1dhh
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:22 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so55195405e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669878; x=1799274678; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
        b=BMhpDcpq8axuECKGgzyIwsk4wK1rkj3060/tJbfYopgeqSyEnfI2Nh8jrYemwOrscl
         AW+H92hfMqSSHzZFDQX8iQqHGErDj1Hr8vs3r2CJt3iY51/uFi1GMeHRg1499SA2UZCq
         Dv3l8K9L31PGfjqyy549ROQO753Ahrm+tQpwsz7asqzfajHO1Jitn3cEKiREmPBkMq21
         zpgdATbLW5CedgVgXCFMIi2RRFDMQA1Now7DzDGB3PyvmYakS9fcF4pexnrHKh/S3QvJ
         7k0m+762u2/BWakSLPcUYpYwKPmo9Ug+CF3pkbbHRuo0PRkhQT77zf1xY74XkDacLopX
         j9TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669878; x=1799274678;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZPuScy4nfZJ1R/r/S7wBXceBgQIUvKBXMTM2hRmJUg=;
        b=IQ7Ego4/S5ypS2mr7lVwItaPbXVt99nR+svSQMfyj9KzRthsMtZBubVUueMtX+Yg+6
         k7pXgmHDqXkqBUyl8oltf4Ig8rMgmJvCocRFrnaW1YZ0utRS4LpVVns6KGtCvxuOY9px
         g77Gro52wVBcztar1YzfswyyAIv01nKbI6BU4V+q9QaDPzYHeCNoGpOt/uwiECj9zq3f
         umQaLOO0jMK6EjZlKLrEPPyQ6BjYIgKwfDlNthMUGoRWavGnecfUdl+e2yLrjtpoJBBm
         MAb9vInCkR5T8wKlFmimiJaJLj/SIXwNyV6E+MY2APZVHtEJDDDmiTNxuii8/T8in8sI
         2Z0Q==
X-Forwarded-Encrypted: i=1; AL+hErFmtni7NMdOQwoUPr8b3EMFxW/KWz8gFCLe+MxZfL14HDa18cWiJ3ENSbeWl9hRLwC8xALf9gcYG4P/vtQH@lists.infradead.org
X-Gm-Message-State: AB4q+uFjHcG3q8nmEARCb7A88GMGwrJus4SPS/qzRZr9rz09Ohzl3I7/
	QT5opYQMBPLJ3noKcMeh71unQXcWPMpcWt5un6e4eAWS6lwKCLAGTSQOizPQhfpNO2k=
X-Gm-Gg: AZFdTZcvVgclLIZk4X5jlBrAT12gJlSklQ5015106D2Gap5Ghbru5sZXmXt+J8zxhqp
	7jkwKIC+g8bytu3jBJHty+Ei3mmSx13yF6mcKGAPmu4zZ89OQpZWmYKXLSvqN1OBDu791d165QT
	UjdA+6GpEeNANll9IbLaDUQhnVtZkFpEZhPIv/F2NazZeBlsxcFhfHdQ4g4qd5Dp6Wiw85H9G2p
	504080rKQ315ZHWOetFrH3QALR/ECejFAblAMqRot5hNb2RW9FUtycWvHHsLdAjOccK4x2DcEOT
	LG8VlH5GAB7bE+/45mVJT0UuKKDjmBud5YRpdvouR5cjvdCZbeCge7DzkE6dOWCqmjnI8jhulWH
	UgCCJUqPly06WGMpQe+FdUavvKYZfTLeUO8ndKA6exo7O7YJX86rgxB3t6RGdmvdgm+fp2dMp8M
	2NAWNMvbXGctSgaw5OiYMVA4QYLbaQt6iDPvzmEFC1hz1Z0M6bIPJhIGjIXvGI9v8F4UIhY48Ci
	mihIELg+CdAjGtjik4tTONADHXMQkUszpdwtnB5yULD7hJQWDv+Jrvuq2k3scGuwtOjRKL1xrkB
	8Qs1A0piRrip6DePY8F9+54g7a9zlv4fuKbtTueo1tj4CcS4CK/yBj+SUCJteKZQp6SQtA==
X-Received: by 2002:a05:600c:3e19:b0:4bd:b783:56d8 with SMTP id 5b1f17b1804b1-4bdcf8b913bmr427026955e9.26.1798669877807;
        Wed, 30 Dec 2026 14:31:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm765523565e9.11.2026.12.30.14.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:16 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:49 +0100
Subject: [PATCH v2 14/15] clk: warn about pass-through clocks with
 recalc_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-14-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3417; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=rIsx5QHF2JcJje60utge/g2fcBogSUfuUhoIyLBiHhE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVJeNX+LD0a9DL2WvvJY0BXRJ+3pDAdWsXTvT2A5s
 jCvtWhZRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACZytp2R4XavyEV+Xcu/DE3X
 z5+ZtduxXskgy+vXu4ntG6tip9xR/sjIsO9KrUh1kZroB/3Iw59yuBfK734Tef9iIxubQAxbYkQ
 2GwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143119_490024_6F39B904 
X-CRM114-Status: GOOD (  19.90  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The framework handles a clock that has CLK_SET_RATE_PARENT and no
determine_rate() as a pass-through clock: it sends rate requests to the
parent without change. This is correct only if the clock runs at the
rate of its parent. A clock with recalc_rate() does not guarantee this.

Give a warning when such a clock is registered, and add the rule to the
documentation. The framework still registers the clock for now.

The description of recalc_rate() says that a clock without it is
initialized to 0. This is only true for a clock without a parent. Correct
it.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 Documentation/driver-api/clk.rst | 7 +++++++
 drivers/clk/clk.c                | 5 +++++
 include/linux/clk-provider.h     | 5 +++--
 3 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/Documentation/driver-api/clk.rst b/Documentation/driver-api/clk.rst
index 294ead519bbf..f7d21b1296da 100644
--- a/Documentation/driver-api/clk.rst
+++ b/Documentation/driver-api/clk.rst
@@ -199,6 +199,13 @@ optional or must be evaluated on a case-by-case basis.
    |.init           |      |             |               |             |      |
    +----------------+------+-------------+---------------+-------------+------+
 
+A clock without ``.recalc_rate`` runs at the rate of its parent, and a
+rate request made to it is passed unchanged to the parent if the clock
+has ``CLK_SET_RATE_PARENT``.  A clock that implements ``.recalc_rate``
+may run at another rate, so it must also implement ``.determine_rate``
+to use ``CLK_SET_RATE_PARENT``: only that callback can tell which parent
+rate gives the rate asked for.
+
 Finally, register your clock at run-time with a hardware-specific
 registration function.  This function simply populates struct clk_foo's
 data and then passes the common struct clk parameters to the framework
diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 5751e9b6d1d2..032de2731408 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4115,6 +4115,11 @@ static int __clk_core_init(struct clk_core *core)
 		goto out;
 	}
 
+	if (core->ops->recalc_rate && !core->ops->determine_rate &&
+	    (core->flags & CLK_SET_RATE_PARENT))
+		pr_warn("%s: %s must implement .determine_rate to use CLK_SET_RATE_PARENT with .recalc_rate\n",
+			__func__, core->name);
+
 	if (core->ops->set_parent && !core->ops->get_parent) {
 		pr_err("%s: %s must implement .get_parent & .set_parent\n",
 		       __func__, core->name);
diff --git a/include/linux/clk-provider.h b/include/linux/clk-provider.h
index f2c1456419b9..c2e77d04e72b 100644
--- a/include/linux/clk-provider.h
+++ b/include/linux/clk-provider.h
@@ -168,8 +168,9 @@ struct clk_spread_spectrum {
  *		parent rate is an input parameter.  It is up to the caller to
  *		ensure that the prepare_mutex is held across this call. If the
  *		driver cannot figure out a rate for this clock, it must return
- *		0. Returns the calculated rate. Optional, but recommended - if
- *		this op is not set then clock rate will be initialized to 0.
+ *		0. Returns the calculated rate. Optional - if this op is not
+ *		set, the clock runs at the rate of its parent, or at 0 if it
+ *		has none.
  *
  * @determine_rate: Given a target rate as input, returns the closest rate
  *		actually supported by the clock, and optionally the parent clock

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

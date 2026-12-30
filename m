Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FA2606A682
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 13:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UFQgdnsM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YKsl7gAP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vNIE0DaTfP3dKUX6WrAiDgzRR8Si+VhZjOJwe2oK0gY=; b=UFQgdnsMZuxUHdApuwQZvEQ1Q8
	mYrBre6N/PlHwWl9lcZZG1+oMmAZ9fW71dsawIluoMWjjv5t+gD5pyUXr58Nm3iYhAOh3jIFwqiZK
	KwxPInWlL4A+ZaOoC8R6xFJDbtTB9G/j20+2LMy83KWpnjOG98hn2Bpnz0ZQK/jb24lOE/29Ox6Zo
	H0LtfQJcEWVHwy/OZZfsF7yqeCWqVZ+8EKdDp5miT06RV/fT+UYEIYV3E/DSkTRIyQSo/37uY42Z4
	kuUwTK8tSF/xk6IX21G3sIH/TNshQ6pBNyTHoFfMU7YjaYezaqwDxfBfKlX1Cf8kXM6BmDzscVigI
	qGKx5y/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitJI-00000005fVL-3X6I;
	Wed, 30 Dec 2026 13:01:44 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xitJF-00000005fUY-2czS
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 13:01:42 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so51601515e9.0
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 05:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635700; x=1799240500; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=YKsl7gAPRyR77Y090nbCTtzOUHdAZFp2nndHpFXWGxFCEXkNuSxEvuNBmsjkkDr8gd
         tEqf+etwHfAT5lpC9eAdREj5PJ2c5AGbRkJwJ21oi5zK2PlAR02oeGZpGSuRzFKC1mcZ
         VQNPvUpMGJzCVqbMrUZyUkkWFBBE2xJTb5hHCjsR+9Y8zm3MbdjLK0L3cAjOg+6BIOJw
         lRFdFRXPlG7wxFdNcbba7anQSqdnFEFDE+ZbKlqC7cbT5WHpSh9X5byvA2YeIj3ECOxN
         xzN4SguDxDY7cYuZ31gb3KwGMRZLZ2Fgpt18XIRvLnz07YO+2ktWUXSSlFeQBYU1NDw9
         ISEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635700; x=1799240500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sPL5hG7fuGKE92C+IyzH1kwFPe21qu1bY3Snk8I0Nt0=;
        b=jAm7BftPTicg5W+3o7WLaCMiQxui2O9zDKQIkIldCX18Ow2MGZKNh9uTGP/+5m6rmp
         5dJdPshFXQTlf7p0Casrpg7Ty23L5d+qHgK1VfUXU2kfZ3HE4IbLzZlwYIPB/uh7kBRa
         77t+zXSA1sh2U0zEoknt9hDvve8z+rJFb0PI9C+lbzq23A4sHaUCYB8etd+doRvIqTkH
         DMOaHtqRpfd4POCfPU6lWSHNylih8CJfsEl0M0PrVY6WwkpBHGJK14te9xf5XUolhWLk
         Kp1wj7fBwTtfOBxdkPbNJiwb7LfYolXK6sOhD2msBb7TUGXfoXbmuNTkZypoTq2zBG+t
         XK1g==
X-Forwarded-Encrypted: i=1; AL+hErGJKLr3iMLNNUsYonbrVZwjnV/dluMQ3IUkL5uSBVFkumxTs82P1/eh6aGarUUNDen0v4PTt0se3dfpViLm@lists.infradead.org
X-Gm-Message-State: AB4q+uEyHyUSqqhBL9ubbsClgrsIa+7Y5PMiIRzOC+Uu2UbJHSwHDuGC
	387CwN8vvOnsDs0wqvekAQKXHmVL/LLq7sCsDC46CTSHS9vH7bS3pwwv
X-Gm-Gg: AZFdTZcZYfyjjAJGY31r13z6Hg/HP/Q+IVGSLSSqoHPhIaYvDaHo7Wqv67kWheY1AxN
	9OPHQ25zKDSbN5h07hItLfVNl9HXUVfmfSdnzwBQ6Nwc5uqnAutQTDOazQHhxTHlsrPV1AfGBA4
	YVjrr6x0AbdnCukxvsVPehpprz/v5UIW29losq+f1Cg4O++g6Va/gVhKUiNvKT7t3t6YXBOycyh
	ETLM7JQHorMjLPBac4COY4rjIcaMGTCq6ommYpuz1mk1JnWxF0QscjSHALdp/mPyNcLO3m3bM5X
	ueyIxP8vjGFSlRgRQxL7hyZYrZ8n7Jdqz04vG++2kzf3RIt9A0Twd3UG/9J6OS6Zep1fItsmNkp
	vzdZm+Nc0I50UjOzHtZGaj7q9WLcZLq0nROE3/oUyXAznFgJgbOhDIHAEMh4TJaQPpYcZ6RC70C
	0mjcQkTDpJ3eeStPm31ZvGvp1ywtvPFV4pysKUDMY3fXcepD8+GURLauzSyOE3e+TfB3BQhpLUW
	AYsHWo+6GjWS+VzdDQk5G2yrpx6/QgXHfXWCVd4LhMeVbVwFMAAkocBkvEsb5+fsybDXS1APOP+
	pi3Lmla4jxl5Ck5NSFmmuxC5CWAGLlhX7HY/+TClGzJ/xPXUbxmamdWttd7ibQA4geQ=
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr436642015e9.7.1798635699419;
        Wed, 30 Dec 2026 05:01:39 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm639844455e9.10.2026.12.30.05.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:01:38 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Igor Velkov <iav@iav.lv>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware suspend
Date: Wed, 30 Dec 2026 14:01:33 +0100
Message-ID: <20261230130133.424646-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_050141_700861_CB1A1FE0 
X-CRM114-Status: UNSURE (   9.80  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

I tested this on a Khadas VIM3 (Amlogic A311D, G12B) with
7.4.0-next-20261221+ (your patch applied on top of next-20261221).

On this board, deep suspend (mem) with the default ondemand governor
used to hang on resume; only the performance governor was a usable
workaround. With your patch, the board resumes reliably and the first
OPP switch after resume no longer hangs.

Tested over a dozen mem-to-RAM resume cycles, including:
 - ondemand idle and several cycles with both clusters forced to 1 GHz;
 - performance -> mem -> ondemand after resume;
 - switching to the top OPPs (1.8 GHz little / 2.208 GHz big) after
   resume.

The firmware leaves the PLLs disabled and in reset as you described
(e.g. HHI_SYS_PLL_CNTL0 goes from 0xd80204fa to 0x280204fa or from
0xd8010486 to 0x28010486; HHI_SYS1_PLL_CNTL0 from 0xd80204e9 to
0x280204e9), and your hooks restored them in these runs.

One observation, in case it is useful for a v2: when the big cluster is
parked on cpub_clk_dyn at 1 GHz while sys_pll was left programmed at
1.608 GHz (saved CPU control 0x64010400, saved sys_pll control
0xd8010486), the resume hook occasionally timed out waiting for lock:

  sys_pll_dco: restore failed pll=0x18010486
  sys_pll_dco: no lock after resume, CPU left on cpub_clk_dyn

The board still resumed and a subsequent switch to performance and the
top OPPs (1.8 / 2.208 GHz) worked, so in our runs this looked like a
benign lock timeout at the lower OPP voltage rather than a hang, but it
is probably worth being aware of.

I only have G12B (VIM3) hardware, so G12A and SM1 remain untested on my
side.

Tested-by: Jose Nieto <jnieto.alaber@gmail.com>

I understand from Jerome's reply that the notifier-based approach is not
the preferred long-term solution; I am reporting this as VIM3 regression
data and am happy to test a rework on VIM3 if useful.

Thanks,
Jose

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

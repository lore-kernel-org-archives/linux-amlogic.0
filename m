Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E70606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 09:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JiTiqlDX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M68GcdSo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DRW2JRu0sBFE32o3f50nao63wowGkjUTbZmUvB6OBNY=; b=JiTiqlDX3Zi8r+WJ0UfPywbsAB
	3kDHdszEus5ylE/Vuv9XUruc1Z8gutLTrylnuHFCl7toeIyI7CA/7zH7NYVrjlYjNd77jXthrJZWV
	QgLYyqOyGz4pQHnaAzBlKAdGIrz17TF0iS8oHQ7wd8v8gJ4FEamDl3FXAbOsUTjOa64h96qZJqDPX
	cWXmibNj/JUHXtw1ikkiF0/9m5EUmGlyuEbaBChycNFUjBbcG8Ii5VFcVf2CwjuCRQ9RQtqNX/4F9
	PCaY2qSTjY5CJnmuTMXt8+Fst+wVo1HQBe8qxjx4+j6TD0fnmmQc+JqDbrZtDo3b9Sd5unpA8yqN1
	bPFKrikw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7OB-0000000G9e5-40OK;
	Thu, 17 Dec 2026 09:03:03 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe7O5-0000000G9bw-2Nvg
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 09:02:58 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-492690dd5daso335841f8f.1
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 01:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498176; x=1798102976; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=M68GcdSoY97S7HjG48EX9b61xayiqImCN7MLXx9NTIKy8jKlX0wA3HIDqp5JpWw/DO
         oEZ+Nkm/TAde72q6zpPHlDnrAOwOnoqvD1WcGvzNQJA65Fp5cUuHXwHn8I6tsEv+eHNo
         lCz7yoOLQO/X2vlKJjFXfn4B6vCWXy1c37NxueD+ZXwoibqb7ierQUXKn/b1yrB+sJC8
         1gXmWO1zCj/vszYm1PmU0W0kjRB6eI9J1dGFPV2GRJOknAEJU0hPiwFDaNQSpBQwYG6M
         fq+d9HveB1VHhbMYU2O3/nLGikQY3dlRtWDyVYXmk1+yL8CYEFOQ7uK/Jt2qKzrLMOy6
         De5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498176; x=1798102976;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ytKiR5QkUoGeOqVOhH8FlCSveiY4E27jGeSFY4E9qTs=;
        b=px+b7oXLPFFGkZHkYS7CI+T+2gyAVwzoxZGmUKke5OIRrM4AK4c3n2uwriHFFCLZcy
         /b/NlG2YLPWGZWsGEZDzB3g9Xwm4cK330ZIQNF304yzkcEXD/8q2JtvLhFG8QvexHQbK
         UxMxqUZrt1NrGn/C+4OjfbBSXm4yURR9n4dCX4A6jkQ/MhC/BFT5Gy9KQG6Q4jZoz0zg
         S8yx4HDgUSj6QheMSG1dJ2K8McSdW3pcw0ie+5XwIuAQPpMrcxPZPO5mD5u0LoMRT/do
         eJlx4netdRLZARnnZMO9oCCXwmv38ISFlOcp685lwtKs8S0ZnDa+Hs5cOVrYZNdy2x2R
         ee0Q==
X-Forwarded-Encrypted: i=1; AL+hErGpfX2kNt+5MhoGE4xQ+gMPRzQZS6znBKw/FaK/9cOpYFYwpGbLYO6eGH2ATKqw6D0/7VVRR4Lz6ceQ2Kpy@lists.infradead.org
X-Gm-Message-State: AB4q+uFwVn2pKAVbEh6l03w2gFjO/8Ea/mmZfpsgmUjmFKRdBUbpm3+y
	DFk78v99IhnTxeW4+u+HsZo3iE2v8c3BjVRdG9Ly3KT6Q1AERGzQUpBd
X-Gm-Gg: AZFdTZeLVmRyq0tW7R/akfJbs54gMQWObxa05SbCdAurmgmTYco/t2xy2gWKB5J3/0T
	ekRkzbXEPlXsXadXpwQevJsLU3NHpGJob0zlZ1HjHXhPjEA9C7iy/0kPILORaOQBU9yRPUapBJ4
	A3YE/g1fwDlElFkl7joYFvI8Qzrg81N/6xyDWhdS1QbwStoHKkCEOWQ8CkYfmGzKPEkAGBg/yIA
	YKY9OUR5DPIjO4/efnhV6fkXgXvEleIcoTkQtIU7VfelY9qzhc5I/d9dckUCrrk1tXmOqF5P2rZ
	+as2uf6XtjuU5Sh3p+kesdEDxzDJ/BvRwLyr5ifDgiRImZNbwHYBG5w4PtSvFXI4j83mIzUEGcz
	ySzdrDJU4gosqhB/gdPu1jSDY074G/R9dMmIUzTRNgxLACpbfaz7t0l+HSpEq1//rdzfuVbgLLQ
	eHZJ24UDax13X/L8gsz0hph6RqrruQF9g9ruzBDy/RP6B05i5NnNIJuUwStrz10o48RCTpS8FHx
	BGbanFcfXMiPpflFnyl2vM20vHl4YVa7mpBIXzmp8oDLa28+ovQ1MICHv5qfuKwheB3+2sEQSC0
	pTV79oa27a71J823T5XS3Vq/txiaKSMux0oo6nqa7wn8NQCCXKm+KIuLj8Z6oEM=
X-Received: by 2002:a05:6000:1a8c:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4ec1af37f29mr1875198f8f.1.1797498175251;
        Thu, 17 Dec 2026 01:02:55 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.158.203])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm11167958f8f.58.2026.12.17.01.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:02:54 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	yinxin_1989@aliyun.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Thu, 17 Dec 2026 17:02:45 +0800
Message-ID: <20261217090245.408911-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216140334.5Buc99Uy@linutronix.de>
References: <20261216094840.149097-1-shanshanzhang711@gmail.com> <20261216140334.5Buc99Uy@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_010257_645791_44CC7199 
X-CRM114-Status: GOOD (  13.03  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On Wed, Dec 16, 2026 at 03:03:34PM +0100, Sebastian Andrzej Siewior wrote:
> Where on earth is this coming from?

Sorry, I got this wrong in v3. I checked setup_irq_thread() again.
It uses kthread_create() to create a dedicated IRQ thread. I was
wrong to call it a kworker.

> No. Provide only a threaded handler.

Yes. In v4 the driver only provides a threaded handler and passes
NULL as the primary handler.

> This makes me wonder if you wrote the commit description or your static
> analyser. Because I would have put this part a little shorter into the
> changelog.

Sorry for the confusion. The static checker found the regmap access.
I mixed up the changes from v2 with the changes against the upstream
driver. I moved the note about use_raw_spinlock to the changelog.

> why not keep the cmd init?

There was no need to move it. I kept the original initialization
and left the NULL check after the interrupt status check.

> could the handler be moved one line up? From here it does not look like
> you would a 80char barrier

Yes. I kept the original name meson_mx_sdhc_irq(), so it fits on
the first line.

Thanks for the review. I will send v4 shortly.

Best regards,
ShanShanZhang

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FBA606A683
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a8D9emY+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XM3/DkJM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UrunTJXbURnM3Rq0BOrMJQY3UVrvAHXDA/5pa7fcvzQ=; b=a8D9emY+8ZrsUlF87IgqqSJfpc
	nLunEEl2BnsNwU5f/6sj/g0ANj5k8HeZp0QB4KAWEevG4ENBluzEv7h9Ge7waKldrPGvsRY4O15ek
	fbr8+k82eX0RqAftpgcA0cIfh4tJxsqvs+fIsylr8BhFIbl5CuFZnd9V1msWYhiWGDR7rYeXeaRWx
	bojNccJ313DwvQ7s1+FHNtNcN9IdApDZi2S0kKnmuxCxW4K0ugB5795ggc+1cmj3EGP2NSKETLmN3
	ta3wTWyACgOZNww0W8OduaS1wcrAFBuXS44YjUKEvH/gVDhxXCZRtQmTsAC1rAzNNKiFlVy8uKvKQ
	WwGzZMlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNm-00000006IYE-15FS;
	Wed, 30 Dec 2026 19:30:46 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNi-00000006IUD-0760
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 19:30:44 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so64160175e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659040; x=1799263840; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=XM3/DkJMgXH9tIqqSxt2p4VPofafMohCsbZal5Z35KHtkB+MEoX4WGReEyvabHnCaC
         PjEIruYRzZ9YzPrcQh9GeAYRNb1wJqdnhCWnlo8OKqqWEnJZ4BJh0tT36BB3flrafK6j
         VmUU+BplTjmfIgLYVinG4NIJB0kG6FwedCZyNAcFEDRy9RSzN1j0RBlsb48FL/ew2XPX
         Ffk1V/8UqjORTSdZmqhsBM+gzo0YwEDXvxrZIaRuLR3VvPHi2VvVzdAqhOiPbCabLSc4
         k74/cSS+CvUO27ofgEghHwpJhA4uGlqZIRP4X6VoFa7Wmh6dSAXUlpa+mexFJZvax4mX
         Z9oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659040; x=1799263840;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=CazxZ/fFqSYD2emdRoJ9huGErb9FHmidRRtfeqV1vA283gS7KB/SmLMfKTRqxqIqwj
         wX1SL3lICkvw5HhRsSPfnBYv9BJcLq6G4ygw/xEhpB4xjE8KvSXGM590aomDn9gndP/+
         Dq0tU2q5YwnzMBDUexrAmwG+l8W12EGgU1d6LHuYFQAQIh6y9Jk1a70eWEf08AAQunof
         6mGXGcEFmC7fJc4WfiU27+iCpW34Su61Ji4AJ4TsNLnggfaysB/kwkuNceTdNmUBj/gJ
         XudnzK5teqQ24SollR2R5P3bGTdWBRJ2gmIIyGvwJlJeWUOt+MhXmf9fZGKEUsU89XGW
         uN7Q==
X-Forwarded-Encrypted: i=1; AL+hErF3/oeeoxBHtyd5fQOky/3AN1u89cik19bD7xxQon3W3F8l2MYvBhLSx5lue0sRo/zkMG0BkMpSDDcoqcCv@lists.infradead.org
X-Gm-Message-State: AB4q+uFVor4aZX8RmoncYv+Ux2Qanpy7Qi4iF/4UXRwj0HCK1xpUdY8C
	8Vqzy/uyAXvGqa2l7ftf27V3vFk84kfCLZMLYoyQCX6G5T7tZyc3IfdqqdajGE49Q9o=
X-Gm-Gg: AZFdTZf/bxBAc7Zv6JirUWTtGXtFBraZE9gKSn6v8gxCn67ud2DrFzelAMKAL05eB3A
	/N3xrpU6AhR2vhrmkp1N+MxtAnEhkPHOzvZDQ1O+FyJA+qXoZG6tdugzaIpcPgbs48aiPeok84D
	nEzADkEFvztk0uLlx4AJ19fIjuPw8v0hnwlWhJ3ms4oypKvVYHYnaU25rdMMT/32nm623FW9TSt
	0bpZEvmRNUFbFL/Ug5dG4RvZG+Q7nBVaqPaBwL7ptpoVaJQ7SwHAIZgu9TlBrxKkF1naRv4Li9q
	QjjnIwqewzgUvt//Xu1MZMYossi5NzmwvONiOwq+rD8HoRitZ77vhFb/PFsgH5htOa3GKuJ7VgP
	V77+31gs9J3RTaoWQ/8dD402BUAfTHjXg5VgzVaD/jJZQDdI3T+j/eqL6knfA0IuS9Qlde3sm0A
	jeMMWD3CXNeAtO0DKXuciKeUv/xDvpvHHSNDiJ4poRWl4pTlP6gUIRRf+pm/H9MGlxZr80hiXua
	DXjr89ITbyFKidrViY/ilYKq2DuzONi2pVcvOJ+hB2FQ/KtAy2pG97cIz9rlqZd7yt+wbxfyYxI
	JGNSkylRVkwbcJAeph01lJqjwuvaz+uD4sXoVOcrHYZJSktJ/pYc+YSvWhWI/2kYiFObDQ==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr471661055e9.31.1798659040155;
        Wed, 30 Dec 2026 11:30:40 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm892950185e9.9.2026.12.30.11.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:30:39 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <87bj6a4vbc.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
 <87bj6a4vbc.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:30:39 +0100
Message-ID: <1j7bgqsh0g.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_113042_085614_F990E069 
X-CRM114-Status: GOOD (  11.49  )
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 24 Dec 2026 at 15:17, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
>> --- a/Documentation/driver-api/clk.rst
>> +++ b/Documentation/driver-api/clk.rst
>
> ...
>
>> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
>> +rate request made to it is passed unchanged to the parent if the clock
>> +has ``CLK_SET_RATE_PARENT``.
>
> Isn't this colliding with the existing definition (clk-provider.h) which
> recommends to initialize the clock rate to 0 if there is no
> .recalc_rate? Maybe this kdoc shall be updated as well.

Indeed, I think kdoc is wrong here. I'll fix it. Thanks.

>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

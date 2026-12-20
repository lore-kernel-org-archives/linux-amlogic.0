Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAA6606A31A
	for <linux-amlogic@archiver.kernel.org>; Sun, 20 Dec 2026 14:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F40poK+/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i8kUsSY/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mncuATfHFdFRAkgFwTqlbcXHsmQUH2Fxi2zGn96XQjE=; b=F40poK+/tPIP1GrAFLxeujSeG5
	xeI/wVjyZWfqDUQXQTA+ModpnnlJqKuxiL6B89BDnsTSrIFhzDizAF/k22uyYMMnnYdN1g21XVWoG
	zW1EJoSlEBtaewgQDKFw66QTTOsMlzecvFmfF0GOFRJ/tiz3jLbi27VzGLPRBCACRAaa8GGqSOYO/
	/FV2gsnVtNN2TEZj/cdUDTMdCftXc/eOGaQLiGrPVPwfthGfzadk4TbGT0X38XIyqYP+P0OTiTGQT
	cWM4bNbIyonxIBlj1PtLHtHDSZ7sRAMfKg+w7gujnpsDjATkRkqQW1e3WLiS7hsEV5KfvX+lZpLev
	W3/8ovXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI9c-00000006MLq-0gmr;
	Sun, 20 Dec 2026 14:44:52 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfI9Y-00000006MKf-1vFz
	for linux-amlogic@lists.infradead.org;
	Sun, 20 Dec 2026 14:44:50 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so2103715e9.1
        for <linux-amlogic@lists.infradead.org>; Sun, 20 Dec 2026 06:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797777886; x=1798382686; darn=lists.infradead.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=i8kUsSY/Gtfay3fClfJ1b7rX2rV0U62p1hczoPJPSi9tm7fYHsCmRXzl3cix4jCGxJ
         AG3wJmank+100Ci/93DkhP0AJyOc2NrpDz1A5CDE/NVBxA5gD2ROhG58qnhKet0TZlwt
         cM9/bziv7Yes2UjqtF2ot+juuc2szQohCmLCOJRCHqA3fWAqS6vwSzKVNXVj1syR/gJO
         9txRQo97e6MtfYm+UvEfHTJzFffIfg5oxEhrRL7GVXR5qxDSHvmFiLauGAZyuDwAtzq4
         +boXnWnpn+S2GbWsdi4l24VR5LLJT5QniYCPdKcy+ykVcDQm5ZFdXmBlwBzC3A6hAJUA
         ogGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777886; x=1798382686;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QiVhCGoJwJqHHU9//L7EJxy0PkvL/+hjL6qWdn2kHcA=;
        b=oZv50gOE44AD9haHYF4VRZuhWJyPVhGHJ4cd76mJdZZ6qTSUQRAmzD4HHd3mYCPo3a
         lwH4ZxraX9urDxNnqutZNnQsmk4O2QYTLkdd2azK4A61aSLIZCaMVuvHeNp5MCcWO/5e
         SQdOrDae7uOIJWy1e+8o3Kdu18pBeIXNkRh+TQcTak4C/zptlZ/DsPkbgFXCeczb08T5
         BpopMBlnm5HTeouGtZi3ACakj570Cqn5Pd0WqbThbMse5ePvQ5PDh7J19594smHS0mCd
         KWyPoxYdTue7BUyhUFO7uIRsFS4h2Iw2drDd2qa3gZkcjaBY7bWfae3BJ82WOOnfsSkl
         yn/Q==
X-Forwarded-Encrypted: i=1; AL+hErErfSsJlt7/8oaiH5hHjHb86kgGOQKBq4GHYhE2Q5yS5Ds/Q8cj8H5KXC3R2aOVNPh6AAXRAXHfH/d8nhz7@lists.infradead.org
X-Gm-Message-State: AB4q+uHjSL0Gl9V1b3xbT24t2zS3hu9o1iwtZ3pxsPzwaTV+hdThIP9W
	CUyDm0XSRJnmyopeBx+kl3N3vQ4JaMCoYMe83J9jACjHDdFhcST7wK5y4/s0Ffo4wKs=
X-Gm-Gg: AZFdTZdz6TzAutO5Iai0ZmWJ0YakpPkDmBw6ZkVr2unFt1U1o396h2m7cUwvWwqq1iM
	JP2SBS4I7au/F5jPrm+NAKIFxxSCoGCk5RfBqxCUOYrlswGiUN5Tsp83H7E6rQ62mmwiaQ9wz/R
	uoBytGgHxpxxbeFs7azzTr5pb8kshVpB8dqgyXyLeiZVHV8kZ0XXjSlfcatbatOg7HDI2M35auF
	NOZyRlOkOOMFqF3BD7BgSg3Jwo6RZIvycRyq8PJ3ADRnoQMTSCkbY4RMCF49CHnhLqC1A0TDMFH
	JTSkM7nICsp/NBURxcud+fngi5epOhhKAsdvU3IXXhX7uo/GYFufpcjP/obV0tTvmgS01cXLGfC
	TAFVIlHnt6ocjm6ydGFCq11VuA0qmdnAF/mNfcGOkFXW1vjZ554wnp4DQ1uAZNrfxsb8VTsMzi0
	1UAeJtBs5Z3eT+ht3P7Hi3h6XFwzhdL0p56KWbBpsJEWxcrKWp6OMzyuZ6ZI1PIb1vZ023hRBW4
	OIJdqJHiBEHLCBIAMVkvOIxL8hGwC0EHi0Py3h+aGqwtpi/hJsj0/cV4Or4mAxxkgtbE9MFCuoL
	pbJLFvbSsBP3ctRsXW+uDWrtGsbTN7iU/yhVgZMOA4zVy6fV+682Bd6WvdJVOcb2Gm00MQ==
X-Received: by 2002:a05:600c:34d6:b0:4bc:30d2:eaba with SMTP id 5b1f17b1804b1-4bdb24f089emr79769485e9.3.1797777886654;
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm117707465e9.14.2026.12.20.06.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:44:46 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Valerio Setti <vsetti@baylibre.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai
 <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman
 <khilman@baylibre.com>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 Valerio Setti <vsetti@baylibre.com>
Subject: Re: [PATCH 0/2] ASoC: meson: audin: extend register range to 1KB
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
Date: Sun, 20 Dec 2026 15:44:45 +0100
Message-ID: <1jmrq02eqq.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_064448_502695_6E333469 
X-CRM114-Status: UNSURE (   8.10  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu 17 Dec 2026 at 11:53, Valerio Setti <vsetti@baylibre.com> wrote:

> Following an offline discussion with Amlogic engineers, it turned out that
> AUDIN actually takes the full 1KB range, not 0x148 as it was originally
> proposed when AUDIN driver was introduced [1].
>
> This work has been tested on 'broonie/for-7.5' because [1] has already
> been merged there.
>
> A big thanks to Martin for the help in gathering this information from
> the Amlogic team.
>
> [1] https://lore.kernel.org/all/20261018-audin-v5-0-4b8cc13a1b22@baylibre.com/
>
> Signed-off-by: Valerio Setti <vsetti@baylibre.com>

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

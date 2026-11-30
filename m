Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C8B606A31C
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cKqdJged;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LBoKjOIf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R3PeBjDZvucKVBwLf6jX7wmbVrSH6Q0xLz/+bfA56o0=; b=cKqdJgedkoIktRgZgEKvIIN9Yd
	ynQf0wBpAZ0wt/+NJDsYlwGDewYt/qwcL6RG9584UKQENWKMsbxW6v195ynCoLne7psFoUVCCURPk
	TbGoaqS92MwKBSk/4h0T84p7QPW9Z8mZB+MFHdJs4U7c19mcG1MuUEUrPWZO1dp2VXgp2UdTFlMXu
	HDuUHu98pCDz1xttAE1HBT/0vRfTyNLfGgre1IbtCZvHVNOyKiqp6FB0+/NAmkWI4XTUY09c4hHC9
	EPb5hyaJT6QHOA34clxhBFeaFbQhQLL4y1DENtxHuK7mcCpKnoIRvoW934at4t+PmSbBq5njDfFEH
	u2CnGOEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1hm-00000004lOs-1mdE;
	Mon, 30 Nov 2026 13:46:06 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1hf-00000004lMi-30xa
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:03 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-498f5fa5103so6244386f8f.2
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 05:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796046358; x=1796651158; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
        b=LBoKjOIfQ5VeutAkVIp0NLhbppwQ5Hl9Pmw0C+aByPPepzBej1VueDCT8iT8sZO25M
         qq2oVl+ji31evRkqN6GcQHcglqoYxIbt/ylOoZbvndD17k7WZ+fGwPLg+4WObuS1XVv2
         I65J6p/F+oS/FDMxaeUe+a3ZzCPn/cvyCj1U591xWh4jV3RyypcCnkx6IasxOrWjrzOn
         59PX09jTS+sq2F6z0+AuMu50D06ef0/wSJJbXTlLpWx/xSUYVCLoQHnLGSJFEIGYD4l6
         p0k5jUu7MRv5ICUsjTEyMNTDiPSKp1Daiea8wA1g7lQT9Cbo61VLcP/4sLRIRlbvU0Rh
         1zdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046358; x=1796651158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ulw4/2HowjWFoRnWxBqL+4eU98sIHAM2i+Y+psHHbxI=;
        b=HzFbdRm3rBCd4SfQP8C9oE62ot23WCK+0UfnHPx2GPAjTydIC7H51m4cuXhXzTmpJM
         BDrzmGm+mX4vKoMlKOHTPsl+1eUSF66Yxb9lp2WEGZ1VLdHykv5MiuQrSTEXyS4/XJNZ
         e/HmAbf7vEekgvh1WNz+yXQbStEVPW9Gn/LNFyAOY5Sm7t8m20AkrgXjHXDQGSm7HT0p
         m5bQzNZZLnBI5W1PYvUh5zmXhvlSwiO04E6JppMZ1t7h7To0bolH98ZxQDsbxHGpZAoz
         0/vdJZAma/+CIXsEGwAzuSf3rtJkCwrIzEzrlvuDXHYi+J2GcRJoiVzkDwGx0NvxHFTs
         Hw7Q==
X-Forwarded-Encrypted: i=1; AL+hErFGlhOXSPy2RYgbpU3Ndtg8EuctMI1BNRxUXXSsRaag8u+4NlR7LeVbhFWf0I5gBImvl5GXjIdEvK+H5d3i@lists.infradead.org
X-Gm-Message-State: APuU4Z9QRR1MCkCDz0YMFUbjBbJJ+Czs2Iuc5lLijF+T53m+O+YXDPE3
	L5GLBxsXzoY5gLp5k96yjNXBD6geK9JqyjKSF1ZdKK9YvAZlJXmE7X8SsX1h/hXmF36oW1GmO+l
	6fp2Eeck=
X-Gm-Gg: AZFdTZevOK9ytMkbRvPOq1KVsix9BT0brENgo4DE6FC8w8OFwer3reO6ws5OTw+D6zm
	XTtyGL04wFsPBkFF58+wKiVs1pYUV6kA8WtiYgzfWC74LBq7TmFQuK1EBS/uz2AcjGBk2CsPQn4
	i1AWX4irirKVL6uqbLURXjWCTtyPsPeQ4OGfE+E7NS+g9NaAl8E1qJ8frS0y4tWCY+R5Cj5btGg
	yAf4MBYhptSRPAIlZjTChu/nJ4vQ2aAFQAWzPFvr0pKqkev9L37XiwbGG64O/KlH2M8HWG2Ihnh
	WTKlsj/V4FDRS2bwJC4kFj7P5edx/lTFz/rDrWzNETB1sv2ZrJZ7E8HVki/UNFGNxnMmsxMP/vo
	8j23FwvwRYgRWNzOKvJkOclX5SPd1Q2/nQMvWOfhOg50M8SylF1OXY7ds2y+dpUoQ97P6saojFj
	0WybboEMl9pSXmuWdj+hstXtIfWNou6ikwQmFng5PMJgXxcTu6CLhDHRql0ClETS+boBpvh1GV+
	aJPyRmiHDiTfUuziSTDCx6BDr00VYaCIJ6mTHVw7Pl78KBrpaYrmY/XnDXhZ6+143xtz931hGql
	L39bmCJiZTVcSWRMFtfb/UO7/66XMcdwTA==
X-Received: by 2002:a05:6000:26c1:b0:4b3:b495:d5ad with SMTP id ffacd0b85a97d-4b3b495d6efmr49412473f8f.23.1796046357645;
        Mon, 30 Nov 2026 05:45:57 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989eesm64417314f8f.50.2026.11.30.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:45:56 -0800 (PST)
Date: Mon, 30 Nov 2026 14:45:55 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Xianwei Zhao <xianwei.zhao@amlogic.com>, devicetree@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Message-ID: <aw19qgHbRH9oGfYL@monoceros>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org>
 <aw18Za1zi5XLNV4r@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <aw18Za1zi5XLNV4r@monoceros>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054559_817372_06E57A14 
X-CRM114-Status: GOOD (  19.73  )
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
Content-Type: multipart/mixed; boundary="===============0410366600267564578=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============0410366600267564578==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="v5dej3uek6gsg335"
Content-Disposition: inline


--v5dej3uek6gsg335
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 02:42:10PM +0100, Uwe Kleine-K=F6nig wrote:
> On Mon, Nov 30, 2026 at 12:06:44PM +0000, sashiko-bot@kernel.org wrote:
> > > pwm: meson: add the PWM count driver data
> > >
> > > To prepare adding support for XYZ which doesn't have 2 but 1
> > > PWM outputs, make the various loops iterater using chip->npwm
> > > instead of the constant MESON_NUM_PWMS.
> > >
> > > Reviewed-by: Alexandre Mergnat <amergnat@baylibre.com>
> > > Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> >=20
> > [Severity: Low]
> > The commit message still contains the literal placeholder "XYZ" instead=
 of
> > naming the target Amlogic SoCs (S6, S7 and S7D) and has a typo in
> > "iterater".  It also omits that this patch adds npwm to struct
> > meson_pwm_data, sets .npwm =3D 2 for existing variants, and passes
> > pdata->npwm to devm_pwmchip_alloc() in meson_pwm_probe().
>=20
> The typo is mine, please still fix it :-)

I forgot to point out: Please don't describe every implementation detail
of the patch in the commit log. So mentioning that npwm is a per
compatible setting now is fine, but passing pdata->npwm to
devm_pwmchip_alloc() is too detailed.

Best regards
Uwe

--v5dej3uek6gsg335
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNfhAACgkQj4D7WH0S
/k7f5wf/aV0hCx4JcGS0JNLYrmQlW0D/882jHGyFjiv+e0ybE233JNiLc2OI+L0y
7wlpeWHIlcMooNYWwggb16jQpNpDV0MFB5qyejAQhz0GPzHIuckH7XG9f7zj+vHB
IAW75ddcCC3KC9vqpstrq9u87465OSSxOYuCSpckUD4RUyxV4dvnZVUcPuj1nPXd
lzb2AuIPPEahKpTNbwiPUC5a5vRphcjZG/UIGD2YDJtPWCG5aIhNDdoYJptGI7OE
8Sez/vhZQjZk2WaOjn61z6G1MqIVIPPOFFSJYR15j3rupRYf6P2abYLvukF/qoeT
MYNt1Uh9w/bZV6oigUMfeanWBj8mUg==
=t5Jn
-----END PGP SIGNATURE-----

--v5dej3uek6gsg335--


--===============0410366600267564578==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============0410366600267564578==--


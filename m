Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2B6606A31D
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 10:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xIURXZim;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e+Ryx08J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ydWWaHiBwHpW+UM4B3O/c2Vt/IZ1+yUBJdr0CQYyDXg=; b=xIURXZimYVznU4MVEB0WiN2Byd
	TvaekzH1M/RK8rn9MuzfqtrRd/Zu2HteUnzvDy25xAlVpowrKRMZVNKjRwij2ezAz6nrHCdirFXYw
	3kyKgzr87Z+FCUEAoWusyPcrMI4eZXxUBjNCJuZNXUSRah2LWPy5sLH8VxD8BP/LB9p+7nMwlS7p8
	naWaVEjeHx1IJje0wLt7TEzZKmWZS0YE5D197ueCm7/XvHBYyGQ5yygc9opl2Vs3Hv15hl63aLr7E
	psj1d8tF8wT0OCpCW98grWURX9QsA77YgCNpjT9F4FyfskgkBfOCGpmGj6au4PyHe+0uw6QkC7fcV
	vhCEfHHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF7x-0000000Bcik-2yDf;
	Wed, 09 Dec 2026 10:42:25 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF7q-0000000BceG-245k;
	Wed, 09 Dec 2026 10:42:24 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9962520003B;
	Wed, 09 Dec 2026 11:42:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796812931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TOSjt/uY3NT7iBCYDCq00DsEtSGSn0NvGs0TKTaQzJI=;
	b=e+Ryx08JDViLRHlejshKMs5x6uxpjV6bvfIPEfc+R1njo5TGsno6jYg1SGbfsIo2rNq7zO
	jOE4kN5eK6rCc2zNjpapcN8ugbyuuKRpqTcKVQvg1/EZ2siVPQRQIxGQp5jiVCnQA5/KG1
	M7Sl7y0rX4h7hFJIq6qmUSjwuvDX/VE08sAxs8KS/SNfKc9OeJirzxwIzwnnYJOQuwMigt
	uPyeIV2kr09SMycmgBIAjuH2LfM4LDPlpchPUrmrO9bSfwWxpG2uvctG9QgvuGmqQn4060
	h4Pd1m3r0YVyD0yB47J3Osv7S7ymIi/+YqQv2N7BoxUetbLKNv2UAw/u/MeIEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796812931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TOSjt/uY3NT7iBCYDCq00DsEtSGSn0NvGs0TKTaQzJI=;
	b=N6hbQy+2qUe9YM+kQ1LH3GhVc8rTolf4W51PEEMJ1e6YoXkMAx7uRP/wmiKlPwl+7a59M0
	KYET4XyQA8zynD3wJqKf9LpNdUCwurr9cliUTYX8JKUa61Nhy4g2xO4d8FaU3Qkd7eX25u
	7vuQEiVf80T3UghJIQ1MX5Z+M8ZnIf6/t1uuM+Ji9B1f5nCp8hPgH5mqUGIngQeg9lW/ap
	1pz9OolDtWQQScLy/2nTSmUvZaeMyxqsBFo7psp9yqWXmQBoRP3mKUcT8SJyaEjnKiVRcD
	ggNX/DXhwCEWMlI2Z7Ist9xeMOAE0SP1tBTdkl2kVNyBq71rzWhXmCAYsZcCOA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796812931; a=rsa-sha256;
	cv=none;
	b=OAy/7MFggdMSWIXyEm7y/goZEY+JR4PPYOU6jqaxeMw0DxriCJuUq/mUUhKHtjCqlp7ugd
	Hlnf5GDqMgUSf1AAQa6Z3or8tH6DsB4UCazubxrZB2a9QRG+I6R6G8/r5CQQRVmItvFfG7
	LY6LZwHsVIdJulriZDEtikG/fThtymFkmaKOMqF6s1Srz0ogrJUifk3OS9TJ3PylW3Iilz
	Tgg9Crgzp9lB8VsLea9BgGB/Pna5OxiqjhRLn3dOAgJABbI19lH1y9kH/s6SXIyiAPws/e
	NQSqt9HJs0Zro1iVJTH2ZlPF24YgYp7upVDnZrJx1ns2GasjU3plVAP4iSkLNA==
Date: Wed, 9 Dec 2026 11:42:11 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Zelong Dong <Zelong.Dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-can@vger.kernel.org" <linux-can@vger.kernel.org>
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024221_294361_EECD66CE 
X-CRM114-Status: GOOD (  20.43  )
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
Content-Type: multipart/mixed; boundary="===============1537499504508266326=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============1537499504508266326==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5h22eunerpt5ukcp"
Content-Disposition: inline


--5h22eunerpt5ukcp
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 09.12.2026 10:37:24, Zelong Dong wrote:
> >> +static void flexcan_top_level_init(struct flexcan_priv *priv)
> >> +{
> >> +	u32 reg;
> >> +	struct flexcan_top_regs __iomem *top_regs =3D priv->top_regs;
> >> +
> >> +	reg =3D FLEXCAN_TOP_TS_EN | FLEXCAN_TOP_TS_EXT_TICK_EN |
> >> +	      FIELD_PREP(FLEXCAN_TOP_TS_TICK_VAL, 10);
> >> +	priv->write(reg, &top_regs->ts);
> >> +
> >> +	reg =3D priv->read(&top_regs->ctrl);
> >> +	reg &=3D ~FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 0x7);
> >> +	reg |=3D FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN |
> >> +	       FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 2);
> >                                                                ^
> > Please define a constant for the "2"
>
> sorry, this is a bit misleading, it should mean a count for glitch,
> which is a pulse width which will be filtered.

> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.

That makes sense. How did you come up with the value 2 here?

[...]

> >>   		clk_ipg =3D devm_clk_get(&pdev->dev, "ipg");
> >>   		if (IS_ERR(clk_ipg)) {
> >>   			dev_err(&pdev->dev, "no ipg clock defined\n");
> >> @@ -2145,6 +2210,12 @@ static int flexcan_probe(struct platform_device=
 *pdev)
> >>   	regs =3D devm_platform_ioremap_resource(pdev, 0);
> >>   	if (IS_ERR(regs))
> >>   		return PTR_ERR(regs);
> >> +	top_regs =3D devm_platform_ioremap_resource(pdev, 1);
> > Add a quirk to indicate that you need the top registers. Use
> > devm_platform_ioremap_resource_byname(), adjust the bindings dts, too.
> ok.
> > Is there a more descriptive name than top available from the data sheet?
> "top-level" is form <FlexCAN Controller Integration Guide>.

Thanks, is this document openly available? If so, please add a link to
the commit message.

regards,
Marc

--
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--5h22eunerpt5ukcp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxkwfwAKCRDMOmT6rpmt
0h1qAQCovwqTCXtzJpIDpsHQYK99sCvbAC3Rto58G70MRcbULwD9EJ0AEH+neo99
SSSUWsYS2Bvr76PMd+7AR/oOkfosdwU=
=N9E/
-----END PGP SIGNATURE-----

--5h22eunerpt5ukcp--


--===============1537499504508266326==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============1537499504508266326==--


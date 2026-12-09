Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBD7606A68F
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 11:34:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IoMIPytV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FTqdx4SG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WgcZdPel6is35/2LwcJA0PY1glfdrFsZGTgh+Ckjk/s=; b=IoMIPytVmesAidkImPZfuht2hC
	/T8mPfsqVle+mXA8ba3rgA+XibCN6/ctQZdjtpKHdLe15aNrqT+b+RE3voo3Pyj9bgC4F/NNn9rot
	d0AIEQjs0wJchYH9E8X+m+YJVW05d8KBmAA3awCSW+Tjnc1skcq5JtFVcRGkwBtdnMOSHMqIJLS++
	0dvl2WeDwSdGWIZr+fLxxPD3xEY1sqy2DjIqCc4G9ZEHIDY54E3BT8R3Ys3CgeHogV771KiCP7956
	8MS7pqg4YEo4uFQva0V8Ov63mrbB6ZvR317J0khtheyvCL/h/y1/RHrTMzjyWjNAucywWZb08Q3ZB
	x7pEeWHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFwE-0000000Brls-24ay;
	Wed, 09 Dec 2026 11:34:22 +0000
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFw8-0000000BrjH-3qBi;
	Wed, 09 Dec 2026 11:34:20 +0000
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 88FBF201460;
	Wed, 09 Dec 2026 12:34:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796816054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TP4Xz+EmNuBgc8td508Te5Xu3xs+UPhF/sNORvvWvL0=;
	b=FTqdx4SGpmNxyEU2D6YnlwiH+4sYz+bQ06/wqmyQSUHsluKDMvkK0WRMr4zaK4UqHe0qZw
	GaUUEot10pfClBT9BrzT/Kt9o7X8xvZAdPF96ltqRlIpF1SOhsFnoGwPtOTqiKM6+NDgYs
	0kWXErax0q9JnXNPmaHJwTrQ24j/N8DWKNEvU4jpkvMaS7j01Rmvr4KI0NN12eZ6dWuUJf
	Hvkbp97oV1+/V3jUYX+4mWelMf3MMHSzwqOdGU5PMGWAaGX7cjEaGk7P4gGpZY1JmV0deh
	d37Tp39kh3zMq+AeJDW7VJLdtNjw5frOp8xO2VncPVdEsqbriM7tIDsiatrw8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796816054;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TP4Xz+EmNuBgc8td508Te5Xu3xs+UPhF/sNORvvWvL0=;
	b=HZX7zVpjk9JYenTP6XFttpZlRwa3zR1piBaGC84xJd3eDEKvUvFxS4f8eV/ZrvwYOc22T0
	e+sWTXjKOz+UfI3LNM/jKI/TYVzAPQ6y/6KPldlnGSjImMq36PWlVKldA6HRiy/II/WmVg
	n4514LpIVYTnZFoREqpo8QVmXVGryR9Z32It/QrUhj7lOezW/pzk1WXY6kgmRlqDm0hPBR
	DprW3J6MpB7GC66m25SkjWdQIck5boEM1PrRYM7cdWRCFlO/tvTqR4odN878UIi3dCL1SO
	U6YSS6lXU36xes8Pi7mgAXFwflcBseNkXTQfSQq2WiauBhP1zedb5VSKtDWnww==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796816054; a=rsa-sha256;
	cv=none;
	b=X80jtzpw6MKnQSMd5kIbD4tKjp+VcvMYMpIu+xqzuxvqxbEYvaXrtp+Cczk72nKEG9ovJr
	R+bRzTEOHAD1sw1xbzJnrRxIhpJd/Iyy2CUy2WMcgB+9/NGJgY3kc4eKM05+BI7Z6isFpH
	ktErWjuj6YYGwxk+Np6z7Dtm/HWDqzWTp7nrxkDn3XD6xsXUFqT+NZC2VYHUkyJHHDabdn
	bPNr4HtYoNrfTBat4nPtHkB4SISV8FMQE3pyC9wMgnZdbj6mJe7hjOkra0TdbGwshoPHwW
	OfPqE1/g70a43kCmloLuJgLdGt91RsSzdLBpE7FFxC5rDzYQX99V0QJ4RC7giA==
Date: Wed, 9 Dec 2026 12:34:14 +0100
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
Message-ID: <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033417_826822_AA8070B0 
X-CRM114-Status: GOOD (  16.88  )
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
Content-Type: multipart/mixed; boundary="===============7830696063454989509=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============7830696063454989509==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gkfritk3zjevvtij"
Content-Disposition: inline


--gkfritk3zjevvtij
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 09.12.2026 11:07:45, Zelong Dong wrote:
> =E5=9C=A8 2026/12/9 18:42, Marc Kleine-Budde =E5=86=99=E9=81=93:
> > On 09.12.2026 10:37:24, Zelong Dong wrote:
> >>>> +static void flexcan_top_level_init(struct flexcan_priv *priv)
> >>>> +{
> >>>> +	u32 reg;
> >>>> +	struct flexcan_top_regs __iomem *top_regs =3D priv->top_regs;
> >>>> +
> >>>> +	reg =3D FLEXCAN_TOP_TS_EN | FLEXCAN_TOP_TS_EXT_TICK_EN |
> >>>> +	      FIELD_PREP(FLEXCAN_TOP_TS_TICK_VAL, 10);
> >>>> +	priv->write(reg, &top_regs->ts);
> >>>> +
> >>>> +	reg =3D priv->read(&top_regs->ctrl);
> >>>> +	reg &=3D ~FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 0x7);
> >>>> +	reg |=3D FLEXCAN_TOP_CTRL_GLITCH_FILTER_EN |
> >>>> +	       FIELD_PREP(FLEXCAN_TOP_CTRL_GLITCH_FILTER_SEL, 2);
> >>>                                                                 ^
> >>> Please define a constant for the "2"
> >> sorry, this is a bit misleading, it should mean a count for glitch,
> >> which is a pulse width which will be filtered.
> >> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.
> > That makes sense. How did you come up with the value 2 here?
>  =C2=A0count =3D <3n * filter_clk_period>
>
> For example, filter clock is 80Mhz, filter_clk_period =3D 12.5ns, count =
=3D
> 2*3*12.5ns =3D 75ns.
>
> value 2 is a typical value.

So the value depends on the filter clock rate?

At 8mbit/s a 75ns glitch filter would be half the bit time, right?
Should it on the bit rate, too?

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--gkfritk3zjevvtij
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxk8swAKCRDMOmT6rpmt
0qdMAP9bYNZ1ngVrUtOAWtwtbHNooLwk8CUa3znTAH2AXUM3zgD/Xc7Xzlo9k9sy
1LFTAKLbYO6O16CeacRfwUe12WtyjQk=
=8SIX
-----END PGP SIGNATURE-----

--gkfritk3zjevvtij--


--===============7830696063454989509==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============7830696063454989509==--


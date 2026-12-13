Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A628606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 12:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cxdj8ddg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=gN8aGvaV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l7ni9eO3Zky7PWD1wPtpfXo7/5U8Klc8LtOnZo+wMDI=; b=Cxdj8ddgKDSLctvwlUOcHmD+lt
	TOg6YQ80+wraVtuyVmgBhnvNVQ4Hutt9pOdy+seHa1eeVSmpRal0cDKVKOjVkE0ZdKq14F6WfB0Ta
	31hiwdi0eQcvuA5iwEd5lZ0KWlMjsMdHvUph9Tmg3yy9MDFnfbzpklpGr5NdV47mGmITnk908/6sh
	Wz/Aox1oinPv94yW22PZI+vW/ZjSfn/E01HN9dFxHLleafyibCCO5uEQMK9uO6l+n+Ze3/tCf/prz
	WC3Xi45W8mejQRBioAu/19HzyeYa1RKsuMEzfccxoIH4WDqe4/pFGH9PN6SVmqEz4/ufwLfE+A2gH
	1GNpN+Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcidz-00000004oDW-2PXs;
	Sun, 13 Dec 2026 12:25:35 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcidv-00000004oBw-0mO4
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 12:25:33 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1819122f8f.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 04:25:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797164729; x=1797769529; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=gN8aGvaVo5xkXfc2HPXI/sO3bywtlvq4ipVuyh0eVClzyfodx3Vys0KkgZYs1KB9dK
         DnUxjofgbNEYQMCCwmjokJeBSeiQ+dTtDEfiomYcsWqxZ1Ql+61YneAZHuDBP/d/27lk
         +rYcQc97uaGZaUDYFwCF72cHhLKcC7ClMM5mN3qPLngoA1jqnWubddEs3vpY+kNlrd0R
         2rGEzX/jErek03ZmqX5jgjFeVWS94aYKGhTNpVk/9rRz5iT41NUM3VDR4wjwb/ix6Ucn
         7eZRow4jyJRb32oBuNNrxmH1aiCgtQYePzcgoevmiOixqzm2tXHRRoX9lnnS4V9UvcFX
         H9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164729; x=1797769529;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pqx/FsNG0zZF8o1pIVc47tQQygBdbL4+2rfIooo9Y8o=;
        b=q/EAd9d12qT79x/F7+u5ZZpAhTDfY2TKmPy6kmTcuOItXYW+96zTsmk8PqzCP7bp9m
         xpGlF1u2MEjLssu60ggXzIYYiu7/yiZu6NNZC3h6vfuoLK9AZ5a6J/htQJXO6WNej4nE
         95bkyaeAFlG/vLTysBxcmKdXFmuRc7ugIaj0B0HAlTgFKdnfl0ARx8IIHA4Nn9ap1e/r
         /xah05F4SJ8d6l3xsF/kxFyH+vsn4eggi2q0t/pEA+ivfCp4A7Hd+x7T2onKd7j1OI7R
         HGwhkWTQdkfUgYpCQrGdwDNarARj/7E/2KcojTYzHib1SZYVXnFD4e9ss0GpIV9vFufx
         3c0Q==
X-Forwarded-Encrypted: i=1; AL+hErGiEv0kqAfCZP5b5awGYwaNqqH+BmYjMBl1JLsVHpf0xNX71LKNPEw/U5Z3CafAKkVfsv5N5tDHqf3T1VzS@lists.infradead.org
X-Gm-Message-State: AB4q+uFY8JcY2oamCJeCtGF/LjyPz9cxnKCbQjP018vqE1efDRu7/k7a
	ZbLPJn4fLdmDgXZAkTocywAhrWtktS7Pg1nZTdT9rvguODNKRqitc8/v6TQH/genz5A=
X-Gm-Gg: AZFdTZe4LMy0qmm7BNOK8OLQ4Hxacsdh/9gLYiQbhQy3TpDHgueOoPWzUZYbk1m54Wg
	KaVoeHbIiE6Z0wy1/MAVxBySORvxFCxU+GZ5LKZPfF4ZaUxYR/YV6HfrmHLcyGshKjdh5iuh/2G
	MiNo255m2Xlm2YA9CfZKe5QuOFsIn6qURR2ahmim9Fjgm3E6V064Hvls5fSwHdyuYYIUTyLId3S
	3/xqiDYlYDlZzA11/57oOluC2HKOi0UZ4YPT2sbbbNZeebnWT9yTV853CNdPR/GxTGfW55x3gVH
	rx2SiDz1CZC0Y1fnxy8CZxKB/Jgy6H+q6LeXyPL16+HPpnKMixzzNNhSsZH3YuCgvjWZx/HtiFx
	Xz02pD2mnre+BtB9nU/j0sf/Y14MoOQEIJTQMPAnqBfyunCrO/ydkW9Od+DHDF6meSFrDiDOD+W
	YgzK43NzkeIqdEJVGWCN+p1KvDBf9+iXf2kI8kqveR7xHJbK1kuEihCGn2whj9rxeqQlKTYpyuK
	SDuWnAR/H6QSfVwoKtJtiYfzZYhD7+QJUVZYJhtEtr2F9Qa5SaowggdUjUecRWOmp3EVnFL1o2G
	3y57/akPt6K9UcdpnsZwPUv7YUyabqQetVYnBFN39YbRYGwPKyr3xc4u
X-Received: by 2002:a05:6000:1a8b:b0:48e:3697:708d with SMTP id ffacd0b85a97d-4e559c4f540mr5341044f8f.12.1797164728230;
        Sun, 13 Dec 2026 04:25:28 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm3679425f8f.8.2026.12.13.04.25.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:25:27 -0800 (PST)
Date: Sun, 13 Dec 2026 13:25:25 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
	Vinod Koul <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
	Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
Message-ID: <ax6ONbmI5eRNSnGH@monoceros>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-7-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261213100421.907799-7-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_042531_515139_45842A57 
X-CRM114-Status: GOOD (  24.16  )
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
Content-Type: multipart/mixed; boundary="===============8342572710604916573=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============8342572710604916573==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="lbg3m7lby6zrtovo"
Content-Disposition: inline


--lbg3m7lby6zrtovo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [RFC PATCH 06/22] phy: amlogic: add the T7 HDMI TX PHY driver
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 10:04:05AM +0000, Lucas Tanure wrote:
> The T7 HDMI transmitter needs its PHY switched on before it sends TMDS
> data, and there is no driver for it. The PHY registers sit in the
> analog control block, next to the HDMI PLL registers.
>=20
> Add a PHY driver that switches the transmitter on and off. The register
> values are the ones the Amlogic vendor U-Boot uses for TMDS output up
> to 165 MHz.
>=20
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>  drivers/phy/amlogic/Kconfig                |  14 +++
>  drivers/phy/amlogic/Makefile               |   1 +
>  drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c | 132 +++++++++++++++++++++
>  3 files changed, 147 insertions(+)
>  create mode 100644 drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
>=20
> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e..a5bb4485d69c 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -12,6 +12,20 @@ config PHY_MESON8_HDMI_TX
>  	  Meson8b and Meson8m2 SoCs.
>  	  If unsure, say N.
> =20
> +config PHY_MESON_T7_HDMI_TX
> +	tristate "Amlogic T7 HDMI TX PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
> +	depends on OF
> +	select GENERIC_PHY
> +	select REGMAP_MMIO
> +	help
> +	  Enable this to support the HDMI TX PHY found in the Amlogic T7
> +	  SoC. The PHY drives the TMDS lines of the HDMI output, and the
> +	  T7 display driver needs it to send a picture.
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called phy-meson-t7-hdmi-tx.
> +	  If unsure, say N.
> +
>  config PHY_MESON8B_USB2
>  	tristate "Meson8, Meson8b, Meson8m2 and GXBB USB2 PHY driver"
>  	default ARCH_MESON
> diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
> index 91e3b9790c03..cade5cb44005 100644
> --- a/drivers/phy/amlogic/Makefile
> +++ b/drivers/phy/amlogic/Makefile
> @@ -1,5 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+=3D phy-meson8-hdmi-tx.o
> +obj-$(CONFIG_PHY_MESON_T7_HDMI_TX)		+=3D phy-meson-t7-hdmi-tx.o
>  obj-$(CONFIG_PHY_MESON8B_USB2)			+=3D phy-meson8b-usb2.o
>  obj-$(CONFIG_PHY_MESON_GXL_USB2)		+=3D phy-meson-gxl-usb2.o
>  obj-$(CONFIG_PHY_MESON_G12A_USB2)		+=3D phy-meson-g12a-usb2.o
> diff --git a/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c b/drivers/phy/aml=
ogic/phy-meson-t7-hdmi-tx.c
> new file mode 100644
> index 000000000000..687823adb97e
> --- /dev/null
> +++ b/drivers/phy/amlogic/phy-meson-t7-hdmi-tx.c
> @@ -0,0 +1,132 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +
> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. I'm working on removing
it and <linux/platform_device.h> already gives you of_device_id without
introducing the unneeded build dependencies that
<linux/mod_devicetable.h> gives you.

Best regards
Uwe

--lbg3m7lby6zrtovo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsejrEACgkQj4D7WH0S
/k7RGwf9HBM8jPCMEFpsgdejkdCEcaXMk/oo42rcKWg8XFLK/QYUen/QR5Zz8LYe
ha74Cu7d2ThLR2ttN36ZCnUHjE3DfIXK3aIOcWNKA3rtkIAvGdvMkhUwTGg5ugv3
tV8+CWEOZawELoKP3cZqN/AkeRXs4L3ESs19IpwqcFiMwfxaGwK+a5VaW99bMbDO
WA2uG03VoQhPWVXhHWUr35APretZA/fMkriTkjxUpzjxhzR0WSCYwzcIAmAzrBOD
eE4z3F8k49KkGbj3J5ilBRDP+LYNfCrz9J/CbRSDEwB4Z+8opaHmUhbcmLyLkQTn
WRMqzGpdst0rWd5R9zyp16Dp1JT85w==
=NW6g
-----END PGP SIGNATURE-----

--lbg3m7lby6zrtovo--


--===============8342572710604916573==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============8342572710604916573==--


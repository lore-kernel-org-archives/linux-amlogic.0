Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DBD606A683
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 09:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U9DlVctd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dOz6McVU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DpPY+p1Rg9FEnFelNeQgkm9hci5g9ItWzDpnn0sD1K8=; b=U9DlVctdcbcfMA2Qxu7GVGSGs5
	q1A0wqhAKPNt4T+ZVnCQb156GeqYHyOtPF4mukEhnUxIUSqPUXsHs+5gOc4HepjIJhXPOROGLsmFQ
	k6y9aJTPO+D2hngP61FsjJUKyhXCQVBsbwj66MBw/wl91kBcwumW5FE9BBWBv9VxYUyIFDjEjSYcP
	R5LCex7TFr5D3leQnnM2aM6NEtZCmp1ZyxL+tzihpyO0wuMYYExp+1sfPD3troHLytLVFg24uFxo4
	x0CWoKAbPQmFIAgHSLqc0iWOXEfl0wKFZBfxmRm6XtlAtZTtck1heI5EC7NRhqju4KGnnVRidaiK5
	HxCXVeoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7Cz-00000001rsM-46jT;
	Mon, 28 Dec 2026 09:40:01 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7Cv-00000001rqL-37po
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 09:40:00 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so1078077f8f.0
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 01:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798450795; x=1799055595; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=dOz6McVUJoAGoNnOZmlsj9peS/asJNy51+lB6WcsAs8UHOSFIIG3/Lk4w1RSHNBMqH
         yseBewU3rqHKkYqX/1nJkga8j0hXIpzmaWOV7boo3XiEjlbaCS9jec+/QHkKciWMiiQf
         CUV5ZxTD09Xaneu2cn0ujNOg4bSTn1D8tOErAZHwhkIUlyQirW8yX0vnrEMJQcO67NR6
         QwasXWizl2Rf3NjPIHfzkhKT8+0nKRByjbYOlUpoo2D8pu3edEKlVfJxYAcOjy6Ksa8g
         smKSmgEorCca6oeH+7cOAFlKlHgIBb3Zp6Cilx6KSQGcaPFpUzi/Iy57r0AFWf2vA/+t
         iVIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450795; x=1799055595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJVZIwE7poAElMB7O/fJ5HCX8h2latdmKn4kTinfdkE=;
        b=0+yIQuKJ7F1AqZ2OoP41FuGTSuNLgkSPulBP1jpZaYtm/YEwALQSKq1m0vam6DXbgW
         YvnGhvQNL1zO06LYoX4SBJvf5A3EmDr2V+wEpqRc2N+r7sQj7GGRsOzWKhWW25rLrrel
         A4wfcIkX+M9z59ri2vU4iYRTm7ueTeTFMKerkrN9F6j7HEzZ1VISzgHmtfAlZK7Z2ewW
         Qn+x0q19QN+hW3Mc6QkzIIcUUY/nLinO7eYwlt/5zf6Qdtyo4iVaGlZdihk1AWg9KXKz
         viPjvaEBZMPU3A0OEfQsA46lxvU26JDn8KFiA/ZFDynb2yc/QzOlWOG4bqcxoK2FU0+w
         ZV2A==
X-Forwarded-Encrypted: i=1; AL+hErGhVDbmhL+5coD22GUg/WbojywxKOaC+8dp3avd5vTQNE8KK1NHXWNxBVWwmdgzZ/x7PHxEy3sCl7r0i/SD@lists.infradead.org
X-Gm-Message-State: AB4q+uF1KfEAs5czAf588E1F7xkhXKKOtGMLtb2uIJ7/pjj15ifhEY7E
	GefCysTAZPhj+lwz/c6v8FRPFkd2Rn+soi3U5zsZI6VuV3GZ6BkBDCVbrq3rXxJwzqM=
X-Gm-Gg: AZFdTZfpZKwIGp4a1SXwVXeogdtYmHQy5g1tvwtL9AyXdj2oUATT8pk1tZJUT07YIgr
	yXJ3H6UdGpJAdzz0LeBAeKwW1WAZ0VlLYHQXKSpC73i8D1GEVZP6klLjGJYVv3KqSAsBdgdW8NR
	6OjEqkCsdVaxbCE1lBb3smm60/ZBw977nLvysX9Rjf2jGiOKD4wNl+3hm8a57Ud+74U35od47gV
	SbuXWX5C7XCwply6ckpY5qw7gT5gKcoml7aNP6mJa+WGgiwDPZIf0yey3nRDTUYIE7TxGMgL/FL
	QhlzPd2t4++Lq4gCffTlJleQ1wmhWRK+2eQtAKcRFO9wCq/3ydlvW9kmlZpixkWJ4qwZXPpDGZF
	npFzowBgkkluVd4dbT6dF49fQDSugI3+lM9Tz//wiuyIRBm5EaJ8FEz2BHKxrwjtIJWaogVasKG
	+YzuCG9c6vgO9FRH4n/HOzfYxWmoQXPyV8/jXP2mOhpH8oATanjffF2hD3wFGzYbD+rGWdSLruj
	OcGiDZTnMykPfsKojyOQgWZKhvt8ESUm63ZxvaD+wQpRKvutRnOJdPZLJMxI3nZZwWBd7VEKrEX
	yV8uJwDQw9mgJcG4b5UhePLGy/kpD+XZEPuHiEemTpMn/6JvQfO+8BV0
X-Received: by 2002:a05:6000:4283:b0:4ed:35eb:5722 with SMTP id ffacd0b85a97d-4effb796fdamr28859140f8f.2.1798450795465;
        Mon, 28 Dec 2026 01:39:55 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm33780540f8f.35.2026.12.28.01.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:39:54 -0800 (PST)
Date: Mon, 28 Dec 2026 10:39:52 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, martin.blumenstingl@googlemail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
	simona@ffwll.ch, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
Message-ID: <azItV8RIxpOd3SSo@monoceros>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261228-cvbs-community-v2-2-aae2a041b48b@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_013957_809794_FD02BD5D 
X-CRM114-Status: GOOD (  13.65  )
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
Content-Type: multipart/mixed; boundary="===============6068868660333967773=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============6068868660333967773==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="y4ae2uzs4oekwtnw"
Content-Disposition: inline


--y4ae2uzs4oekwtnw
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 2/6] phy: amlogic: Add a new driver for the CVBS DAC
 (CVBS PHY)
MIME-Version: 1.0

Hello,

On Mon, Dec 28, 2026 at 05:11:11AM +0000, Cheng Li wrote:
> +#include <linux/mod_devicetable.h>
> [...[
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You're only using
platform_device_id form is and that is already provided by
<linux/platform_device.h> with less build dependencies.

As I'm working on removing <linux/mod_devicetable.h>, I appreciate if no
new includers are added.

> [...]
> +static struct platform_driver phy_meson_cvbs_dac_driver = {
> +	.driver = {
> +		.name		= "phy-meson-cvbs-dac",
> +		.of_match_table	= phy_meson_cvbs_dac_of_match,
> +	},
> +	.id_table = phy_meson_cvbs_dac_device_ids,
> +	.probe = phy_meson_cvbs_dac_probe,

Only aligning the ='s below .driver looks strange to my eyes. In my
experience such alignment diverges over time so better don't try it from
the start. I recommend a single space before a = as you did in the
structs above phy_meson_cvbs_dac_driver.

Best regards
Uwe

--y4ae2uzs4oekwtnw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLmQACgkQj4D7WH0S
/k4tQgf/fn7kToPaw44iC92QuV3nhnbSRVWxIJJ84dv4zQJhpyNUIaNwiJO7l1lm
wbSKZRAkMfDJhFgN/gmIxV1BrXWG4BZndGDwsE6+KEzh4zLGTRr8+vd5CM5FJ+RU
S/BnHi0jyb09L6QmH36aK5Z/gFtDZyooD5wE2v959TBVLMaQ+JuyifTav0yz3ytW
gB3o6VfqC1GJWoxVe5A6npVLKHvnhAvccizfwgYshTKbdpbX6PIXMteOW0ySnhVM
HC3fydp76VJBOo0NVXLMOIcoro900mowp+jRFp1UQIEP94sRnjvbAsJSZtnnt860
7xWiZr9rlWp+PxXlKrwy5fx51SMhjg==
=S/ZR
-----END PGP SIGNATURE-----

--y4ae2uzs4oekwtnw--


--===============6068868660333967773==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============6068868660333967773==--


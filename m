Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5262606A327
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 13:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dP8WQQdN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AglCz28l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=njjdw44fG1O8plfPilxsfxz4wqFw7J3240wnZXq2+No=; b=dP8WQQdN1Hkhg6EPDFOqGySD6h
	mUb7j+sKQdqRkCAayoyUqZJ2sGRi3yEpJhGChh8pms8rFjKxmpIige7PjOscONwZeccPE9SB11eAZ
	5vantlyqmiLfJaYkYyBHtOOr7QzXUXvmS41azJK+AnPzHR+mD6Hmdl14Zy68Y/Q9K0O2Kfodv47kL
	fvFEcdzfIgUzr1/8G3jJzP9EjtGXtKdB2MXKv4HtFbUc+s4nLpywaWwEVclM+5eo1Axm7dBZoaAfs
	IcIpBJNXIZWlTgk9YBKhsYIGX0IMGjexigxGIcbt6g5Gbr+q6Ow8pckTFqT/qdqDYIC9l/mPFsINW
	SqPgPIAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdO-0000000Bcm8-1844;
	Wed, 02 Dec 2026 13:44:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYkdN-0000000Bcli-3nTK;
	Wed, 02 Dec 2026 13:44:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2281D41257;
	Wed,  2 Dec 2026 13:44:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D21D1F00897;
	Wed,  2 Dec 2026 13:44:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219072;
	bh=AVoncKdjcELagHVTEBQFBWATImhfvjD7ekfLkzz6GpE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=AglCz28lQGYFTszeucy2Mk+ZLo+OA7GkFCMr4PsSG369JPk6gei93BdSPqhpU8+o9
	 7+BwhsJiwtk/EP0yrcTUrSvlYRltrfnXOHr5c1zBAbT0emaGJA1SCxnyGkSNwQwe12
	 2gWk8vfR/9VexQUCP3gwgEOvbHdP9FLxA28QDYN0hCdRcLKM84qaJuAeSW+Pvufqgo
	 GLabQcMNbmRODadEqV2BXumsDbAvlUQyprC9hFDRed5czXxAYv7OWQw9nJiJ1ubfty
	 ez/JOOKkrBNqmdSclqyfyeKmqqjladWN2TaWZwVJlj+v3sYs+ojXKrAxWf4tolbFHx
	 FAHOE/2BzomJw==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 mfd@lists.linux.dev, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-mediatek@lists.infradead.org, Benson Leung <bleung@chromium.org>, 
 Guenter Roeck <groeck@chromium.org>, chrome-platform@lists.linux.dev, 
 Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>, 
 Michael Hennerich <michael.hennerich@analog.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Marek Vasut <marek.vasut+renesas@gmail.com>, 
 James Ogletree <jogletre@opensource.cirrus.com>, 
 Fred Treven <fred.treven@cirrus.com>, Ben Bright <ben.bright@cirrus.com>, 
 Support Opensource <support.opensource@diasemi.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Samuel Kayode <samkay014@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 patches@opensource.cirrus.com, linux-renesas-soc@vger.kernel.org, 
 linux-sound@vger.kernel.org, linux-omap@vger.kernel.org, 
 imx@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com, 
 Linus Walleij <linusw@kernel.org>, 
 Thomas Richard <thomas.richard@bootlin.com>, linux@ew.tq-group.com, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Tim Harvey <tharvey@gateworks.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Sven Peter <sven@kernel.org>, 
 Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Saravanan Sekar <sravanhome@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 =?utf-8?q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, 
 Fabrice Gasnier <fabrice.gasnier@foss.st.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Liviu Dudau <liviu.dudau@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Heiko Stuebner <heiko@sntech.de>, 
 linux-samsung-soc@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 asahi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
 linux-sunxi@lists.linux.dev, linux-rockchip@lists.infradead.org, 
 Peter Tyser <ptyser@xes-inc.com>
In-Reply-To: <cover.1795431460.git.u.kleine-koenig@baylibre.com>
References: <cover.1795431460.git.u.kleine-koenig@baylibre.com>
Subject: Re: [PATCH v5 00/17] mfd: Use named initializers for arrays of
 *_device_data
Message-Id: <179621905524.59988.15018570618278620920.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:44:15 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev-80538
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMyBOb3YgMjAyNiAxMjoxNzo1OCArMDEwMCwgVXdlIEtsZWluZS1Lw7ZuaWcgd3Jv
dGU6Cj4gdGhlcmUgd2VyZSB0d28gY29uZmxpY3RpbmcgcGF0Y2ggc2VyaWVzIHdpdGggYSBzaW1p
bGFyIGdvYWw6Cj4gCj4gIC0gdjQgb2YgbXkgc2VyaWVzOgo+ICAgIGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL2NvdmVyLjE3OTQzNDcwNTkuZ2l0LnUua2xlaW5lLWtvZW5pZ0BiYXlsaWJyZS5jb20K
PiAKPiAgLSBQYXdlbCdzICJtZmQ6IHVzZSBkZXNpZ25hdGVkIGluaXRpYWxpemVycyBmb3IgYWNw
aV9kZXZpY2VfaWQiCj4gICAgaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMTA0LWFj
cGktbWZkLXYyLTAtNjRiOWRlZTNiYWFmQHRoZWdvb2RwZW5ndWluLmNvLnVrLwo+IAo+IFsuLi5d
CgpBcHBsaWVkLCB0aGFua3MhCgpbMDEvMTddIG1mZDogYmNtMjgzNS1wbTogUmVtb3ZlIG1lbWJl
ciBvZiBzdHJ1Y3QgYmNtMjgzNV9wbSB0aGF0IGlzIG9ubHkgdXNlZCBsb2NhbGx5CiAgICAgICAg
aHR0cHM6Ly9naXQua2VybmVsLm9yZy9sZWUvbWZkL2MvNzY1NGVjMmQ4OGZlClswMi8xN10gbWZk
OiBiY20yODM1LXBtOiBEcm9wIHVudXNlZCBoZWFkZXIKICAgICAgICBodHRwczovL2dpdC5rZXJu
ZWwub3JnL2xlZS9tZmQvYy80ZmRlNzFlYzViOWQKWzAzLzE3XSBtZmQ6IGtlbXBsZDogU2ltcGxp
ZnkgZGV2aWNlIGFic3RyYWN0aW9uCiAgICAgICAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9sZWUv
bWZkL2MvZjdhMzc5MjczNGQ5ClswNC8xN10gbWZkOiBscDg3NTY1OiBFeHBsaWNpdGx5IHNldCBk
cml2ZXIgZGF0YSBmb3IgdGhlIGdlbmVyaWMgZHQgY29tcGF0aWJsZQogICAgICAgIGh0dHBzOi8v
Z2l0Lmtlcm5lbC5vcmcvbGVlL21mZC9jLzRiNTdkMjY1ZDdmYwpbMDUvMTddIG1mZDogbXQ2MzYw
OiBEcm9wIGlycmVsZXZhbnQgX19tYXliZV91bnVzZWQKICAgICAgICBodHRwczovL2dpdC5rZXJu
ZWwub3JnL2xlZS9tZmQvYy81OGZkOGVhYjExYzMKWzA2LzE3XSBtZmQ6IHJ0NDgzMTogRHJvcCBp
cnJlbGV2YW50IF9fbWF5YmVfdW51c2VkCiAgICAgICAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9s
ZWUvbWZkL2MvZGYyMzRiMTVlNmYwClswNy8xN10gbWZkOiBEcm9wIHVudXNlZCBhc3NpZ25tZW50
IG9mIGkyY19kZXZpY2VfaWQgZHJpdmVyIGRhdGEKICAgICAgICBodHRwczovL2dpdC5rZXJuZWwu
b3JnL2xlZS9tZmQvYy9jZmUwNGEyZTM1ODAKWzA4LzE3XSBtZmQ6IERyb3AgdW51c2VkIGFzc2ln
bm1lbnQgb2YgcGxhdGZvcm1fZGV2aWNlX2lkIGRyaXZlciBkYXRhCiAgICAgICAgaHR0cHM6Ly9n
aXQua2VybmVsLm9yZy9sZWUvbWZkL2MvNWRmZDg1OTQwNzA4ClswOS8xN10gbWZkOiBpbnRlbC1t
MTAtYm1jLXBtY2k6IFVzZSBuYW1lZCBpbml0aWFsaXplcnMgZm9yIGRmbF9kZXZpY2VfaWQgYXJy
YXkKICAgICAgICBodHRwczovL2dpdC5rZXJuZWwub3JnL2xlZS9tZmQvYy82MjMyM2RkYTQ0YmUK
WzEwLzE3XSBtZmQ6IFVzZSBuYW1lZCBpbml0aWFsaXplcnMgZm9yIGFycmF5cyBvZiBpMmNfZGV2
aWNlX2lkCiAgICAgICAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9sZWUvbWZkL2MvMjQzNDE2Nzhm
NmIxClsxMS8xN10gbWZkOiB0d2w2MDMwOiBVc2UgbmFtZWQgaW5pdGlhbGl6ZXJzIGZvciBvZl9k
ZXZpY2VfaWQKICAgICAgICBodHRwczovL2dpdC5rZXJuZWwub3JnL2xlZS9tZmQvYy9hNDg4OGVi
MzZlODIKWzEyLzE3XSBtZmQ6IFVzZSBQQ0lfREVWSUNFKiBtYWNyb3MgdG8gaW5pdGlhbGl6ZSBw
Y2lfZGV2aWNlX2lkIGFycmF5cwogICAgICAgIGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvbGVlL21m
ZC9jLzk2NmUxMWQ0YTM2MQpbMTMvMTddIG1mZDogVXNlIG5hbWVkIGluaXRpYWxpemVycyBmb3Ig
cGxhdGZvcm1fZGV2aWNlX2lkIGFycmF5CiAgICAgICAgaHR0cHM6Ly9naXQua2VybmVsLm9yZy9s
ZWUvbWZkL2MvNzBiZDhhNGU3YWJlClsxNC8xN10gbWZkOiBVbmlmeSBzdHlsZSBvZiBkbWlfc3lz
dGVtX2lkIGFycmF5cwogICAgICAgIGh0dHBzOi8vZ2l0Lmtlcm5lbC5vcmcvbGVlL21mZC9jLzYx
OTczY2ExYzEwYQpbMTUvMTddIG1mZDogVW5pZnkgc3R5bGUgb2YgaTJjX2RldmljZV9pZCBhcnJh
eXMKICAgICAgICBodHRwczovL2dpdC5rZXJuZWwub3JnL2xlZS9tZmQvYy85Y2I2MjgyZjk0ZDgK
WzE2LzE3XSBtZmQ6IFVuaWZ5IHN0eWxlIG9mIG9mX2RldmljZV9pZCBhcnJheXMKICAgICAgICBo
dHRwczovL2dpdC5rZXJuZWwub3JnL2xlZS9tZmQvYy8xNDgzNzM3ODYyNDAKWzE3LzE3XSBtZmQ6
IFVuaWZ5IHN0eWxlIG9mIHBjaV9kZXZpY2VfaWQgYXJyYXlzCiAgICAgICAgaHR0cHM6Ly9naXQu
a2VybmVsLm9yZy9sZWUvbWZkL2MvY2NiMDU2MDU2NmU3CgotLQpMZWUgSm9uZXMgW+adjueQvOaW
r10KCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2lj
Cg==

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9390606A329
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 17:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0zDu36F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U7XTylbu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Eu5FOKp8c2CL2IxFCe86jIdjCbZv4hcuB5lbXgVY4l0=; b=k0zDu36FTjYG7phg3H1v1Efwff
	u8z6b+podH6te3bO2b+KBEpihlLvh4Ma2rJYGAi+JpGhznJNdz1lArS7BpAuLWpKgltxatufilUu0
	ucZJbTIV5/ggbfQ6lVLh6jTSt6JvpSsnwZsXu3bZb7YZ3DnfqB0M2VUExdo2Oi1BBqCE/hKYUUG78
	tjoJj2s9MA2OwxzJ71wHaS1gkOcOBxn8RhL+OJDV+VC5F+4AJyT9Rx7vWdV3dHqDK/CJp2tpPWi7P
	Qwo6oUhNcQyAjrgowh78gYpXOQCLo/6/RfJe/SGU5xvdy30VsLZINMDJbxfXAyilz+DD+zL4qdJuK
	BOcBtvew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9xE-00000008OKB-1nUe;
	Mon, 14 Dec 2026 17:35:16 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9xD-00000008OJt-1RE1;
	Mon, 14 Dec 2026 17:35:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A97C96203C;
	Mon, 14 Dec 2026 17:35:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64C91F01564;
	Mon, 14 Dec 2026 17:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269714;
	bh=M4ywIaeBE32rDH+riwKySxgPsUcBxKm8yB2Zo1m1NGI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=U7XTylbuesesrMk6fzBucvuLcPWpx8U332typXRihncCum+FaojsM+LQhe435D+dx
	 DO1atLHrMj9rCQj4JZRhw+yvfhvFqonmyjl0goAm+cidWWMqJT/ILH3wBFrlAWJH0N
	 M5tz43puVGT258zvAmegkxOpPNdNlvG2BPRg8GmGaUi3nww3SQqG6iNY8ysvwNXcBQ
	 ZXTgv648HJ29UWf0Qs/MEYkuQW9spbxrsQyScDerhNJw736Wjx5dcOcOD1yIttYGw1
	 cZUnPq7tD0U88ZE/F1C0zo+c88mc0SLQ7xyXBCv9YDp1sdap/TvPxI+Ob9WdQm+p9F
	 qyUJCB7iqahSw==
Date: Mon, 14 Dec 2026 17:35:02 +0000
From: Lee Jones <lee@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org,
	=?iso-8859-1?Q?Michal_Miroslaw?= <mirq-linux@rere.qmqm.pl>,
	Niklas =?iso-8859-1?Q?S=F6derlund?= <niklas.soderlund+renesas@ragnatech.se>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
	Al Cooper <alcooperx@gmail.com>, Alex Dubov <oakad@yahoo.com>,
	Allen Pais <allen.lkml@gmail.com>,
	Apelete Seketeli <apelete@seketeli.net>,
	Aubin Constans <aubin.constans@microchip.com>,
	Binbin Zhou <zhoubinbin@loongson.cn>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Cavium Inc <support@cavium.com>,
	Christian Loehle <christian.loehle@arm.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Georgi Djakov <djakov@kernel.org>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Hiroshi DOYU <Hiroshi.DOYU@nokia.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Jaehoon Chung <jh80.chung@samsung.com>,
	Jan Glauber <jan.glauber@gmail.com>,
	Jarkko Lavinen <jarkko.lavinen@nokia.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Josua Mayer <josua@solid-run.com>,
	Juha Yrjola <juha.yrjola@nokia.com>,
	Kamal Dasu <kamal.dasu@broadcom.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
	linux-mips@vger.kernel.org, linux-mmc@vger.kernel.org,
	linux-omap@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Phil Blundell <pb@handhelds.org>, Pierre Ossman <drzeus@drzeus.cx>,
	Pramod Gurav <pramod.gurav@linaro.org>,
	Ritesh Harjani <riteshh@codeaurora.org>,
	Robert Richter <rric@kernel.org>,
	Samuel Ortiz <sameo@openedhand.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Tony Lindgren <tony@atomide.com>, Ulf Hansson <ulfh@kernel.org>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Subject: Re: [PATCH 00/13] mmc: Assorted bug fixes across MMC host drivers
Message-ID: <20261214173502.GO4353@kernel.org>
References: <20261123191703.179283-1-lee@kernel.org>
 <CAPx+jO84v7nKe7h+x00MiDw1ZC19Q7t9rjwTMuiOO63ZVSq-bw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAPx+jO84v7nKe7h+x00MiDw1ZC19Q7t9rjwTMuiOO63ZVSq-bw@mail.gmail.com>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAxNCBEZWMgMjAyNiwgVWxmIEhhbnNzb24gd3JvdGU6Cgo+IE9uIE1vbiwgTm92IDIz
LCAyMDI2IGF0IDg6MTfigK9QTSBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPiB3cm90ZToKPiA+
Cj4gPiBUaGVzZSBpc3N1ZXMgd2VyZSByZXBvcnRlZCBieSBTYXNoaWtvLgo+ID4KPiA+IE5vbmUg
b2YgdGhlc2UgY2hhbmdlcyBoYXZlIGJlZW4gdGVzdGVkIG9uIHBoeXNpY2FsIGhhcmR3YXJlLgo+
ID4KPiA+IExlZSBKb25lcyAoMTMpOgo+ID4gICBtbWM6IGNhdml1bTogUmVtb3ZlIE1NQyBzbG90
cyBiZWZvcmUgZGVzdHJveWluZyBzbG90IHBsYXRmb3JtIGRldmljZXMKPiA+ICAgbW1jOiBjYXZp
dW06IFByZXZlbnQgc2xvdF9wZGV2W10gb3V0LW9mLWJvdW5kcyB3cml0ZSBkdXJpbmcgcHJvYmUK
PiA+ICAgbW1jOiBzZGhjaS1tc206IFJlc3VtZSBydW50aW1lIFBNIGJlZm9yZSBhY2Nlc3Npbmcg
cmVnaXN0ZXJzIG9uIHJlbW92ZQo+ID4gICBtbWM6IG1lc29uLWd4OiBGYWlsIHJlcXVlc3Qgd2hl
biBkZXNjcmlwdG9yIGNoYWluIERNQSBtYXBwaW5nIGZhaWxzCj4gPiAgIG1tYzogano0NzQwOiBT
a2lwIERNQSBjbGVhbnVwIGluIFBJTyBtb2RlIGR1cmluZyBwb3N0X3JlcQo+ID4gICBtbWM6IHJl
bmVzYXNfc2RoaTogR3VhcmQgaG9zdC0+Y21kIGFjY2VzcyBpbiBpbnRlcm5hbCBETUFDIGlzc3Vl
IHdvcmsKPiA+ICAgbW1jOiB0aWZtX3NkOiBTeW5jaHJvbmlzZSB0aW1lb3V0IGhhbmRsZXIgd2l0
aCByZXF1ZXN0IGNvbXBsZXRpb24KPiA+ICAgbW1jOiBvbWFwOiBTaHV0IGRvd24gY292ZXIgdGlt
ZXIgYmVmb3JlIGRpc2FibGluZyBjb3ZlciBCSCB3b3JrCj4gPiAgIG1tYzogcmVuZXNhc19zZGhp
OiBEaXNhYmxlIGludGVybmFsIERNQUMgQkggd29yayBpdGVtcyBvbiByZWxlYXNlCj4gPiAgIG1t
Yzogano0NzQwOiBBcHBseSBETUEgbWF4X3NlZ19zaXplIGxpbWl0IHRvIHVuaWZpZWQgdHgtcngg
Y2hhbm5lbAo+ID4gICBtbWM6IGR3X21tYzogRGlzYXJtIGNlbnRyYWwgd2F0Y2hkb2cgd2hlbiBl
bmRpbmcgYSByZXF1ZXN0Cj4gPiAgIG1tYzogcmVuZXNhc19zZGhpOiBGaXggU0RJTyBtYW51YWwg
dGFwIGNvcnJlY3Rpb24gaW4gU0RSMTA0IG1vZGUKPiA+ICAgbW1jOiBzZGhjaS1icmNtc3RiOiBI
YW5kbGUgYWJzZW50IG9wdGlvbmFsIHNkaW9fZnJlcSBjbG9jayBpbiBwcm9iZQo+ID4KPiA+ICBk
cml2ZXJzL21tYy9ob3N0L2Nhdml1bS1vY3Rlb24uYyAgICAgICAgICAgICAgfCAxNyArKysrKysr
KysrKysrLS0tLQo+ID4gIGRyaXZlcnMvbW1jL2hvc3QvY2F2aXVtLXRodW5kZXJ4LmMgICAgICAg
ICAgICB8IDE1ICsrKysrKysrKysrKystLQo+ID4gIGRyaXZlcnMvbW1jL2hvc3QvZHdfbW1jLmMg
ICAgICAgICAgICAgICAgICAgICB8IDE0ICsrKysrKysrKysrLS0tCj4gPiAgZHJpdmVycy9tbWMv
aG9zdC9qejQ3NDBfbW1jLmMgICAgICAgICAgICAgICAgIHwgIDYgKysrKystCj4gPiAgZHJpdmVy
cy9tbWMvaG9zdC9tZXNvbi1neC1tbWMuYyAgICAgICAgICAgICAgIHwgIDcgKysrKysrKwo+ID4g
IGRyaXZlcnMvbW1jL2hvc3Qvb21hcC5jICAgICAgICAgICAgICAgICAgICAgICB8ICA4ICsrKyst
LS0tCj4gPiAgZHJpdmVycy9tbWMvaG9zdC9yZW5lc2FzX3NkaGlfY29yZS5jICAgICAgICAgIHwg
IDkgKysrKy0tLS0tCj4gPiAgZHJpdmVycy9tbWMvaG9zdC9yZW5lc2FzX3NkaGlfaW50ZXJuYWxf
ZG1hYy5jIHwgMTMgKysrKysrKysrKysrKwo+ID4gIGRyaXZlcnMvbW1jL2hvc3Qvc2RoY2ktYnJj
bXN0Yi5jICAgICAgICAgICAgICB8ICA2ICsrKystLQo+ID4gIGRyaXZlcnMvbW1jL2hvc3Qvc2Ro
Y2ktbXNtLmMgICAgICAgICAgICAgICAgICB8ICA4ICsrKystLS0tCj4gPiAgZHJpdmVycy9tbWMv
aG9zdC90aWZtX3NkLmMgICAgICAgICAgICAgICAgICAgIHwgMTYgKysrKysrKysrKysrKystLQo+
ID4gIDExIGZpbGVzIGNoYW5nZWQsIDkyIGluc2VydGlvbnMoKyksIDI3IGRlbGV0aW9ucygtKQo+
ID4KPiA+IC0tCj4gPiAyLjU2LjEuNzUwLmdmNzBkYzY4MmNmLWdvb2cKPiA+Cj4gCj4gUGF0Y2gg
MS01LCA3LTExLCAxMyBhcHBsaWVkIGZvciBuZXh0LCB0aGFua3MhCgpTdXBlcnN0YXIhICBUaGFu
a3MgYnVkZHkuCgpJIGhvcGUgYWxsIGlzIHdlbGwgd2l0aCB5b3UuCgotLSAKTGVlIEpvbmVzCgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxv
Z2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

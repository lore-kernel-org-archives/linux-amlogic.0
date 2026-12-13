Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0543C606A32E
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 13:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xcFXZfDh;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=gx7eZDEG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:CC:To:Subject:
	From:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T8kzwMdKCf6TvgL+62v/Ep3wrQVk1n8SnO3KtJix5qE=; b=xcFXZfDhg7/dJWHvCyJwC53wfm
	lB/fBIHPmmQSc99ZUV/L0tZgjg/Z6xgwfuSEJKebxoTDpokLISYmo3Eco9cxoW3z9lpG4bUoE7TRD
	c75MEJeE6hAR4uc3mpRaX8EiczxBDGjuivbtEqOEvSuG1T+qgC2bjK3mPwHZ5uK0hFwDdqmjbukJ9
	2zEgYbuPj1X1Hn2WhOWfODNNqOtfdA+hqi22a7pCL0tIUuYwXI3CpkRRfYiu8qqzBHST1tE9qzsWg
	no1B7DVaYQ5j/KXe71072QKbfZzUTqv/Xuv5viM73ojYhcfLz34VxSRhIo9qmYufXUtdlIPwKMMuk
	fon+55Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjf2-00000004zl4-2pl3;
	Sun, 13 Dec 2026 13:30:44 +0000
Received: from 3.mo546.mail-out.ovh.net ([178.33.251.186])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjey-00000004zj0-1IoA
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 13:30:43 +0000
Received: from ex.mail.ovh.net (unknown [10.111.174.106])
	by mo546.mail-out.ovh.net (Postfix) with SMTP id 4jnPMD1PrTz5vY7;
	Sun, 13 Dec 2026 13:30:32 +0000 (UTC)
Message-ID: <8e6c01bd-0dfe-43b7-a803-17634b262568@aliel.fr>
Date: Sun, 13 Dec 2026 14:30:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: <linux-kernel-dev@aliel.fr>
Subject: Re: [PATCH v6 05/13] phy: amlogic: meson-hdmi-tx: Add GXBB, GXL, GXM
 and G12A support
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
CC: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong
	<neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome
 Brunet <jbrunet@baylibre.com>, Vinod Koul <vkoul@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>, Ulf Hansson <ulfh@kernel.org>,
	<devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-amlogic@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<linux-phy@lists.infradead.org>, <dri-devel@lists.freedesktop.org>,
	<linux-pm@vger.kernel.org>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-5-5ccdf57a6cf5@aliel.fr>
 <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
Content-Language: en-US
In-Reply-To: <CAFBinCD0DrA_pb8gGDSdNKDHDbXfUYG1eo0Si70pdFY7tfbaoQ@mail.gmail.com>
X-ClientProxiedBy: CAS11.indiv.local (172.16.1.11) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797168631; h=from:to:subject:date;
 bh=AGCoxj2XLjKBu5DSGrZ3FLTBDJ+bZyNPoVtNKxWvETY=;
 b=gx7eZDEGQuyPvO5HVSe7IfQjUJzOg89WK/kH5oU0V/fVvbcohgsj1ZGNjLfNxFW4nlutpkpHMjnWmvoRXux17ha6wFQI/jUUjfuwsv90S5sp2EzLv81B0kKO3AMX9ljtGs0CHZ8ER7uRFJAG9vFJ0Pgh7dwgKMTbiQVxMs2iMD+lcrzgt+jhnEkjXxvTuoYNtcVUoZ26PtpgdKhI8ZbeD876xbyw0Afb9Alq8RCmgTkL9mTYSKsbggv1YVRI9V7meLIdmJwflroRXDfiMxySgBCsjTCM96lT6ud1MW7+j33Ifq6qWvjkEc1uuCCZQH4Z6bDqyJxDp1I5qzkGhDrhXw==
x-ovh-tracer-id: 11383129535908613484
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGk3IXqLdfSZNRRA2Rk/slcNI19ZN5TiDt7gP0XnoMiAGK5WT3z6fYMVvETRa6/4eNXmSukwNU6FGHxak8RXwJ7xlXQEm/xaXG5vem1OXR+syvzHDTxLqZ1TICfhM+7oVOQYavKfdtfgNBb/XlomquOSzmyZIsAJwQ0ErA3sVTUp3R+nCFrwMvYv5FNHgWZgRGb3YVwSG8aAomj7lTSUCwp0dcg1VyO7tfjc1yIFPMYAUefR5UVPvi7XvIbLY2PFUIgQXXIDcamLt2GPrEr+wwmCErLnUKidh3N5ONaNdlnThpktZdvZoZCGtBk18MQ2GTM36PJbuLPrSIIKHX1yCAeHupNotBBCsTf8aGu1KsV7YKZDRi2bO39zBPllniDO0m7BzqqXQyac9Wm5QXR8dr7YJex+WZ5ByEhTK9nDSpEC35LW6vtF8Ox8UlwO5qSZvMIa987hxI9y+3fU8fzN0wGohrYZMNUyqw8s1nKS5HfP7ek0LNjX1Nk/0X9k5t7NZWTvyIx+RL4AyAcfXbXodOlAKWNds2EWsaCzSsLafo/MJbpEdAxpWMAXEtQlKRoQ2QRjs8Vm0Z4viEk+ZtDuHta4Ukh1P8CeZ7wJGM3A9wCe41J44B2KJHXGo/h652upy0MsjFOUtvhFsXnG5NTmprl8G6WHqPEbaxQIAl81+Rhgg
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_053040_486185_004F60C8 
X-CRM114-Status: GOOD (  20.92  )
X-Spam-Score: -1.7 (-)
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTIvMTMvMjYgMDE6MTAsIE1hcnRpbiBCbHVtZW5zdGluZ2wgd3JvdGU6Cj4gSGkgUm9uYWxk
LAo+IAo+IHRoYW5rcyBmb3IgeW91ciBncmVhdCB3b3JrIQo+IAo+IE9uIFR1ZSwgRGVjIDEsIDIw
MjYgYXQgOToxM+KAr1BNIFJvbmFsZCBDbGF2ZWF1IHZpYSBCNCBSZWxheQo+IDxkZXZudWxsK2xp
bnV4LWtlcm5lbC1kZXYuYWxpZWwuZnJAa2VybmVsLm9yZz4gd3JvdGU6Cj4+Cj4+IEZyb206IFJv
bmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgo+Pgo+PiBFeHRlbmQgdGhl
IE1lc29uOCBIRE1JIFRYIFBIWSBkcml2ZXIgZm9yIHRoZSBIRE1JIFRYIFBIWSBmb3VuZCBvbgo+
PiBBbWxvZ2ljIEdYQkIsIEdYTCwgR1hNIGFuZCBHMTJBIFNvQ3MuIFRoZSBQSFkgaXMgY29udHJv
bGxlZCB0aHJvdWdoCj4+IHRoZSBISElfSERNSV9QSFlfQ05UTDAuLjUgcmVnaXN0ZXJzIG9mIHRo
ZSBzYW1lIEhISSBzeXN0ZW0gY29udHJvbGxlciwKPj4gYnV0IGRpZmZlcnMgaW4gdGhlIGFuYWxv
ZyBzZXR0aW5ncywgaW4gdGhlIENOVEwxIGVuYWJsZSBiaXRzCj4+IChGSUZPIGVuYWJsZSBhbmQg
RklGTyB3cml0ZSBlbmFibGUgb24gR1hCQiBhbmQgbmV3ZXIpIGFuZCBpbiB0aGUKPj4gcHJlc2Vu
Y2Ugb2YgQ05UTDMgdG8gQ05UTDUuIE9uIE1lc29uOCwgdGhlIFBIWSBub2RlIGlzIGEgY2hpbGQg
b2YgdGhlCj4+IEhISSBzeXNjb24sIHNvIHRoZSByZWdtYXAgaXMgc3RpbGwgb2J0YWluZWQgZnJv
bSB0aGUgcGFyZW50IHN5c2Nvbi4KPj4gR1hCQiwgR1hMLCBHWE0gYW5kIEcxMkEgYXJlIGluc3Rl
YWQgcHJvYmVkIGFzIGF1eGlsaWFyeSBkZXZpY2VzCj4+IGNyZWF0ZWQgYnkgdGhlIG1lc29uLWd4
LWhoaS1zeXNjdHJsIGRyaXZlci4KPj4KPj4gVG8gc3VwcG9ydCB0aGlzLCBtb3ZlIHRoZSBNZXNv
bjggaGFyZGNvZGVkIHZhbHVlcyBpbnRvIHBlci1Tb0MgbWF0Y2gKPj4gZGF0YSAocmVnaXN0ZXIg
aW5pdCB2YWx1ZXMsIHJhdGUgdGFibGUgYW5kIG1heGltdW0gVE1EUyBjaGFyYWN0ZXIKPj4gcmF0
ZSkuIFRoZSBUTURTIGNsb2NrIGlzIG5vdyBvbmx5IHJlcXVlc3RlZCBvbiBNZXNvbjgsIHRoZSBv
bmx5IFNvQwo+PiB3aGVyZSBpdCBpcyBuZWVkZWQuCj4gQSB3aGlsZSBiYWNrIE5laWwgaGFzIHNo
YXJlZCBhIGRpYWdyYW0gd2l0aCBtZSB3aGljaCBleHBsYWlucyB0aGUKPiB3aG9sZSB2aWRlbyBj
bG9jayBoaWVyYXJjaHkuIEknbSBub3Qgc3VyZSBpZiBJIGNhbiBzaGFyZSBpdCwgYnV0IGluIG15
Cj4gd29yZHM6Cj4gLSBIRE1JIFBMTCBpcyB0aGUgcm9vdCBvZiBhbGwgY2xvY2tzIHJlbGV2YW50
IGZvciB2aWRlbyBzaWduYWxzCj4gLSB0aGUgSERNSSBwaXhlbCBjbG9jayBpcyBkZXJpdmVkIGZy
b20gaXQgKHZpYSBPRDEsIE9EMiwgT0QzLCBWSURfUExMLAo+IFZDTEssIC4uLikKPiAtIEVOQ1Ag
SERNSSBmZWVkcyB2aWRlbyBkYXRhIHRvIHRoZSBIRE1JIGNvbnRyb2xsZXIKPiAtIEhETUkgY29u
dHJvbGxlciBjcmVhdGVzIFRNRFMgcGFja2V0cwo+IC0gYXQgdGhlIHNhbWUgdGltZSBIRE1JIFBM
TCBPRDIgaXMgdGhlIFRNRFMgY2xvY2sgd2hpY2ggZmVlZHMgdGhlIEhETUkgUEhZCj4gLSBIRE1J
IFBIWSByZWNlaXZlcyB0aGUgVE1EUyBwYWNrZXRzIGZyb20gdGhlIEhETUkgY29udHJvbGxlciBh
bmQKPiBzZW5kcyBpdCBvdXQgb3ZlciB0aGUgd2lyZQo+IAo+IFNvIG15IHVuZGVyc3RhbmRpbmcg
aXMgdGhhdCBIRE1JIFBIWSdzIFRNRFMgaW5wdXQgaXMgc3RpbGwgcHJlc2VudCBvbgo+IHRoZSBu
ZXdlciBTb0NzLgo+IFRoYXQgZG9lc24ndCBtZWFuIHRoYXQgd2UgaGF2ZSB0byB1c2UgaXQgYXQg
YWxsOiBldmVuIG9uIE1lc29uOC84Yi84bTIKPiB3ZSBjYW4gb21pdCByZXF1ZXN0aW5nL2VuYWJs
aW5nIGl0IHNpbmNlIGl0J3MgaW1wbGljaXRseSByZXF1ZXN0ZWQgYW5kCj4gZW5hYmxlZCB0aHJv
dWdoIHRoZSBIRE1JIHBpeGVsIGNsb2NrIHRyZWUuCj4gCgpUaGFua3MgZm9yIHlvdXIgZmVlZGJh
Y2suClNvIHdlIGNhbiBtYWtlIHRoaXMgbW9yZSBnZW5lcmljLCBhbmQgbWF5YmUgdXNlIHRoZSBz
YW1lIGJpbmRpbmcgYXMgeW91CnN1Z2dlc3RlZCBvbiB2NCwgdG8ga2VlcCBldmVyeXRoaW5nIHVu
aWZvcm0gZXZlbiB3aXRoIG5ld2VyIFNvQ3MgbGlrZSBTNC9UNy4KCj4gCj4gQmVzdCByZWdhcmRz
LAo+IE1hcnRpbgoKCi0tIApCZXN0IHJlZ2FyZHMsClJvbmFsZAoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QK
bGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

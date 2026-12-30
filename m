Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE6F606A685
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 19:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w6L6MqWY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dmxFJ5ER
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UlzrfxDGixP8rJnYNBhMDVmfO9Ufi0rWLF+6Brb7O4w=; b=w6L6MqWYVWtO+iq+Q7qSi3fsl+
	pA7lV1VLWtDH6BCjDS4giaFgg9Mwj0uLmRZ0mLDhT0G7MHj0qbcF7YKU8ThUFeGTrB0nr9OpWF4sC
	ZiJHfCBHYnjNGvLUmDDvUAmISIoq5G12BOC5CWC23mttrPmPxtgCELv9A+1Y5g2E7THJYybD+T78M
	ZWXzSffJCCalzfcwQqusLyr4CzWLGeVGCMKdLh2DYnb5Hpreu+hLeZhPFus/rJ351MsRyf+eYuDCq
	6qJn5rNqfEljUC0WcrCIA6aqS8X0o2pqhU3X98Ug5w62aLgFw+eJjwGl1OO9HTKvBWcKV188qCNlI
	8IZimsrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizL9-00000006HxP-2n0N;
	Wed, 30 Dec 2026 19:28:03 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizL6-00000006HvZ-0XTq
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 19:28:02 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4413504f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 11:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658878; x=1799263678; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=dmxFJ5EReMQsXEiucLOIyUgjT+LRmgdc0Kig+9pivE345Bwf7DAgxPQ/cvW//M2vMF
         VTumT9v4yyRCrHx6haMmZ2tDZxiKom9rZcIkU4qVs81evt/nRts/EaotNhnI+41/+zjG
         nZsqak0A7VMHivAm65uqhQ78h+Eu5Z9+r8xo+v8AhaA78DMtQLyUtCKLaDKanpDsi9oE
         d9plOe40D5orWKGLtedGxBwwi5Dq6YeNoi3E01DP76YAam+USFoOtT3DFwIAXfFz/obH
         Sza9rv56/YQ0gpyuLRskklOSyy0J7Cc3Vp7/xliZ0FYLxkPbq7+PgHc+Avp4djf/uNdz
         VrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658878; x=1799263678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=FA76JRohOycVRqlKMb4VL/u2cYcBKPYAVlR6nOiu0Yg1H3cShUZDAvL2vi+vGQeBZI
         24AuV4mTIT26oPVgR+bY3hrwNxG9eNiiaqAEL+vPic7X0TCJrmWC6g2A/rzvwQr9S6ne
         DWJ9VJ8RkG/DZnYkZRHL9wQTfZ7ipLAtvRUCAKHkpLy9eUf1FJllIbOmjbCqEz7adalj
         80HZnCx8C0QZhyBfebhXlj/tsL8E/C1e7NviVgfREf/jBMF8oOR8mOWxsbsePwR3v/ww
         XKMdufHdxIkOrc/2mkU24rvzDqL+DjENdWlVbcbiMSKmcmEnZN29ZKrWVWdLPIJgiMRl
         4wxA==
X-Forwarded-Encrypted: i=1; AL+hErHLDeWfwZoSN7El28tNacY5h2ggJS3JHNZzwjzlCvzdz5ekxUCg/PCu5NRUysSSomm4ON0zspG7yGjlxnw6@lists.infradead.org
X-Gm-Message-State: AB4q+uH4qU/hMvoH6Zf8DQlT4fsTm0VQLCmdk0oxr/VGQzjlTdxvg/3a
	PxSgwdinMt0nkP/gv9lnXCVjci6ZiJNlcO4IK/ZbB3eVhGc25XoHGleLOcp77yY/XdA=
X-Gm-Gg: AZFdTZel7eLiSeE6L26NwfWmdKiLUkkXQeKx4LxORoeISWnwy0RLsncvcCz6V2LtiMg
	ALv6SdG0MSlSjGPibbki0WlUa8h+lLvoH2hg+0RBoEeNSZFmLZQkn2O14Kmp+yqXXtwluEnQ2F4
	3a24cpdHBkIes3EUf7z10E2AYsQnVnb0Tqa9F4HVEvDwYUDSD6NU0OzFeyviuqY8loMbNb27vaK
	FmJstQdsdcZxK67dJqiCvvBX2KD46BkX5s6vPBd8YzFJ7XEWSdn+pedPkhC8GQPG1VTtLBnCZw5
	yh659jWCLsatRYN+sahazsncefE2NjEK+swl3/Cm2mjsVdMisDHV7yg00jY9xDJp8+jf64z6bEI
	8C/TA0oBm8Bv9nWpI0WIeflaTVI9jXK8K4UGzgHjxJtMd8TYl+vtdXiVuh4kJrzTORt9BcXN/Vs
	X2+Z6ZxcYYLv1567FQFs9ixhAQHFacQoGUb3esp58bfXWslFBCS+8Bz6viTc/kPBntL0L6A2ls3
	UVEVpziOR9TtVp5fs59yxDhdHjsjBiGFfHV/AAQoOEgfwS9tHM0+wp2wChM1wXxh9dE9VxViyzO
	KhOVQptfu365OrDnOMtAL7hI95s1XDxmz517Gu1PXnGPTl756WfzTdO45+HOFDIEfw7DpiezfTM
	n6Wog+wypHli4uRsM
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr42982687f8f.24.1798658878276;
        Wed, 30 Dec 2026 11:27:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm20912066f8f.0.2026.12.30.11.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:27:57 -0800 (PST)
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
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <875wwi4v6t.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <875wwi4v6t.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:27:56 +0100
Message-ID: <1ja4lmsh4z.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_112800_207989_11F94351 
X-CRM114-Status: GOOD (  15.28  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1IDI0IERlYyAyMDI2IGF0IDE1OjIwLCBNaXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFs
QGJvb3RsaW4uY29tPiB3cm90ZToKCj4gT24gMTgvMTIvMjAyNiBhdCAyMDowNTowOSArMDEsIEpl
cm9tZSBCcnVuZXQgPGpicnVuZXRAYmF5bGlicmUuY29tPiB3cm90ZToKPgo+PiBjbGtfY2hhbmdl
X3JhdGUoKSBoYXMgaXRzIG93biBjb3B5IG9mIHRoZSBwYXJlbnQgc3dpdGNoIHNlcXVlbmNlIG9m
Cj4+IF9fY2xrX3NldF9wYXJlbnQoKS4gVGhpcyBjb3B5IGhhcyBubyBlcnJvciBoYW5kbGluZy4g
SWYgdGhlIGhhcmR3YXJlCj4+IHJlZnVzZXMgdGhlIHN3aXRjaCwgdGhlIGZyYW1ld29yayBjb250
aW51ZXMgYXMgaWYgdGhlIGNsb2NrIGhhcyB0aGUgbmV3Cj4+IHBhcmVudC4KPj4KPj4gVXNlIF9f
Y2xrX3NldF9wYXJlbnQoKSBpbiBjbGtfY2hhbmdlX3JhdGUoKS4gV2hlbiB0aGUgY2xvY2sgaGFz
Cj4+IHNldF9yYXRlX2FuZF9wYXJlbnQoKSwgX19jbGtfc2V0X3BhcmVudCgpIGNhbiBub3cgcHJv
Z3JhbSB0aGUgcmF0ZQo+PiB0b2dldGhlciB3aXRoIHRoZSBwYXJlbnQuCj4+Cj4+IElmIHRoZSBo
YXJkd2FyZSByZWZ1c2VzIHRoZSBzd2l0Y2gsIHRoZSBjbG9jayB0cmVlIG5vdyBrZWVwcyB0aGUg
b2xkCj4+IHBhcmVudCwgYXMgdGhlIGhhcmR3YXJlIGRvZXMuIGNsa19jaGFuZ2VfcmF0ZSgpIHN0
aWxsIGRvZXMgbm90IHJlcG9ydAo+PiB0aGUgZXJyb3IuCj4+Cj4+IEZpeGVzOiAzZmEyMjUyYjdh
NzggKCJjbGs6IEFkZCBzZXRfcmF0ZV9hbmRfcGFyZW50KCkgb3AiKQo+PiBTaWduZWQtb2ZmLWJ5
OiBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0QGJheWxpYnJlLmNvbT4KPgo+IFJldmlld2VkLWJ5OiBN
aXF1ZWwgUmF5bmFsIDxtaXF1ZWwucmF5bmFsQGJvb3RsaW4uY29tPgo+Cj4gSSBkb24ndCBrbm93
IGlmIHlvdSBpbnRlbmQgdG8gcHJldmVudCB0aGVzZSBmaXhlcyB0byBiZSBiYWNrcG9ydGVkIG9y
Cj4gbm90PyBJZiB0aGF0J3MgdGhlIGNhc2UgSSB3b3VsZCByZWNvbW1lbmQgdG8gZXhwbGljaXRs
eSB0ZWxsIGl0IHdpdGggYQo+ICBDYzogc3RhYmxlLW5vLWF1dG9zZWwgdGFnIChJIGRvbid0IHJl
bWVtYmVyIHRoZSBleGFjdCBsaW5lIGZvcgo+ICB0aGF0KS4gSWYgeW91IGhvd2V2ZXIgZG8gaW50
ZW5kIHRvIHNlZSB0aGVtIGJhY2twb3J0ZWQsIGFuIGV4cGxpY2l0IHRhZwo+ICBtaWdodCBiZSBy
ZWxldmFudC4KCkdvb2QgcG9pbnQuIEkgZG9uJ3QgaW50ZW5kIHRvIGhhdmUgdGhpcyBvbmUgYmFj
a3BvcnRlZCwgbm9yIG1vc3Qgb2YgdGhlCm90aGVycy4gVGhleSBhcmUgYmVoYXZpb3IgY2hhbmdl
cyBmb3IgdGhpbmdzIHRoYXQgZG9lcyBub3Qgc2VlbSB0byBoYXZlCmJvdGhlcmVkIHRvbyBtYW55
IHBlb3BsZSBzbyBmYXIuIAoKPgo+IENoZWVycywKPiBNaXF1w6hsCj4KPiBfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwo+IGxpbnV4LWFtbG9naWMgbWFpbGlu
ZyBsaXN0Cj4gbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCgotLSAKSmVyb21l
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

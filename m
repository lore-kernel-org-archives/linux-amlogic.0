Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473FE606A31F
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 09:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2e86WLJZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lcl3XZGe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:To:References:Message-Id:Cc:Date:
	In-Reply-To:From:Subject:Mime-Version:Reply-To:Content-ID:Content-Description
	:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k0jOGIubj45z1ilSD0av5cRJ67T0ogIC6sHZNyr+N9Q=; b=2e86WLJZdTptWweTHD7plLwVvg
	VX4j6Dm2NoDDAU+b+JbHiL2ygD8qOhYJTz/cYELv3eUKAkGBGxu6TPRCIWo0SbVAvuQzsflyt4FKW
	52hILeTYYxQzqbP9YorpOLpXM9mpSXU5jT9jzkM3GMHVu2k6AMZY5HpAGClZnxf4rIA3pzuq7aIHK
	FvGSh6q22RO70ukrnNR7B+P08daU6c/ISjYeROz1e56HbkFBLK4kgtNhKQGJmKJH0dYWZHaALkeqU
	9MfUvmylw+/8FnIZcH7xXTrKWOLcZCXFybuvOsd4eGDLt9OoHELF560ZvoczCCLp+pzVGutPeDL9H
	hzjWVdNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTiL-00000003kpl-0dIJ;
	Tue, 29 Dec 2026 09:41:53 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiTiH-00000003koX-1UAB
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 09:41:51 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4efb90d8790so3858147f8f.0
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 01:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537307; x=1799142107; darn=lists.infradead.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9M6h/Xd1bhbWD7IgAZClBlUOVcc1D0h5NiBgJPe5HMQ=;
        b=Lcl3XZGeMxjzuluB9wjgSrPvNTEGjajdWlKLtphCT9Ra9SuwbJ/LADQAOPcx062Xat
         sJj/VOL9WeL6HdgBXktOr6fteIsIJ1nhik42D1eI9iVCKhPhN3oLff+7bjoIqv4lCc7b
         HNOnW5g1fjtGRLMGVz+Cuz2PRGIvexiOIsrBJ3rXG7fmyxPkFkHQndhuvXcfx96q3mJc
         GEcYum0vXHhEn99dm34IcMIR3D51aG9aAlEHX9Qk1Uzru/lokS1GELaQfHwDVMcKwf6Z
         gqiAc7ZFZ7cBeAnD8M7bgSRracfm4iAR+dN99/WsbBXrrtdSssK04C/ufMZT9/jDeHvY
         6lRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537307; x=1799142107;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9M6h/Xd1bhbWD7IgAZClBlUOVcc1D0h5NiBgJPe5HMQ=;
        b=ZkXaDCy/+/bCoUGvPcHLcZg6vtEpl8+ikWDnvRkjKySjqiWVMp923jHsaKYmpJ2wmQ
         67aeMGPwsXlhCXhd6NzuckfN5GI1RLoDkRQuooD1kADyV0t6LXphQJCHGvM5ony1hF7M
         EO34beXCqeMQt9zVK9q4plHgqnXzKvzAXw11x+OQ/TvJPUCsy90laY2wQFy67UKIPBHg
         52retJ3wvDJHB6VGYFrrKrdeeXGI6ZJw1jT9vkOrUyYXyWOvfO/PNd/wpjD0X44WqUDa
         Cc+lzdgH6SIG+Av9qmqdEkn6eZdeRE1G4bFmUu9cxnwGnJQRaJ6vr+vw6xDYRMxPU4ia
         XXWw==
X-Gm-Message-State: AB4q+uG3ivb5qDZgvgnqSA3u1VIHy+o/u1aqiEcqvPS9h2kJLj7CdtHp
	lNR4MSOpKERY4PgoIWx9t1d2RoOxTi5aXVYZwQbUSLL6DXoSayF+Gt1WMWSUqjKK
X-Gm-Gg: AZFdTZdvWd5x4fJLIqqJrmpnjBgqCXtOEH6+uVWFQR7mEr1CSNnbhi3ddLN93VIY7ep
	Nrg6MQFaoSBefQw57BM4eIRxQdh7LlDqH1/3vFcXU4XVmrVmTuFcNYycbn7Ql5ePOrGE3j8tWz5
	LXztWzd0XdInSsnM1HjwbFWNKgaYU7TYJ3QFeeESMWOcDCrz+KugN0ety+mn8k5ia3S2UYn6g6+
	m9x7/duzMR7F24xZ4NqLwD+u+GQEbeFSSVZuE70vZVaCH7RDDd1+Kgw5hmNfsC8oCPiqQEwClPd
	WmI0qJVEtj9pSBvKITy0PVwz0zERygmBW+96njRWmbo04ggUEaP5UG0E4EnvUvovc33oJeKPsnZ
	yi3xTDLFBrv/38G9xv6g2l8+knFvuo4mgu4gaFzaEyM8LgJqIua3KWWHCbOH5dgUXhB5MdCkPJE
	oZ8Szmt5uhm7ZXcR0OC2cN7ESA3pbH6rRYHn8bcgrBvVvpEWULT+UilJ4/22q3t5a8wLF8hA/7A
	LlzuK54ui4Wv3De7eTBueHqlv2bcLzOXKWTkRlML5HkdKAU1TRJxk+zDU3U3J54T6ON62LzQOae
	1OY/JS8IyjUkY2De2JHYQTAlxwNJWuodvTc4mQZXfn93EPL+DIPAaeQm0B4pePau9M3SvdewHti
	mFxxFYQ==
X-Received: by 2002:a05:6000:2b85:b0:4ef:e29:396e with SMTP id ffacd0b85a97d-4effb7a6a97mr21228354f8f.6.1798537307012;
        Tue, 29 Dec 2026 01:41:47 -0800 (PST)
Received: from smtpclient.apple ([87.200.95.144])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm47968318f8f.48.2026.12.29.01.41.45
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:41:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH v4 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
From: Christian Hewitt <christianshewitt@gmail.com>
In-Reply-To: <20261228171402.4227-3-jomadeto@gmail.com>
Date: Tue, 29 Dec 2026 13:41:33 +0400
Cc: linux-amlogic@lists.infradead.org
Message-Id: <3D5D1C50-173B-47EE-AE4E-C14A9E621B50@gmail.com>
References: <20261228171402.4227-1-jomadeto@gmail.com>
 <20261228171402.4227-3-jomadeto@gmail.com>
To: Josema <jomadeto@gmail.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_014149_440037_A54128C9 
X-CRM114-Status: GOOD (  20.74  )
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBPbiAyOCBEZWMgMjAyNiwgYXQgOToxNOKAr3BtLCBKb3NlbWEgPGpvbWFkZXRvQGdtYWlsLmNv
bT4gd3JvdGU6Cj4gCj4gQWRkIGRldmljZSB0cmVlIGZvciB0aGUgTWFnaWNzZWUgQzQwMCBQbHVz
LCBhbiBBbWxvZ2ljIFM5MTIgKEdYTSkKPiBiYXNlZCBUViBib3guCj4gCj4gLSBFdGhlcm5ldCB1
c2VzIHRoZSBpbnRlcm5hbCBQSFkgaW4gUk1JSSBtb2RlLgo+IC0gVGhlIFNEIGNhcmQgZGV0ZWN0
IEdQSU8gaXMgdW5yZWxpYWJsZSAoZWxlY3RyaWNhbCBub2lzZSBvbiB0aGUgQ0QKPiAgc2lnbmFs
KSwgc28gYnJva2VuLWNkIGlzIHVzZWQgdG8gcG9sbCBmb3IgY2FyZCBwcmVzZW5jZSBpbnN0ZWFk
Cj4gIG9mIHJlbHlpbmcgb24gaG90cGx1ZyBkZXRlY3Rpb24uCj4gLSBCbHVldG9vdGggKFFDQTkz
NzcpIGlzIGF0dGFjaGVkIHRvIFVBUlRfQSB3aXRoIFJUUy9DVFMuCj4gCj4gU2lnbmVkLW9mZi1i
eTogSm9zZW1hIDxqb21hZGV0b0BnbWFpbC5jb20+Cj4gLS0tCj4gQ2hhbmdlcyBpbiB2NDoKPiAt
IEFkZCBTUERYLUxpY2Vuc2UtSWRlbnRpZmllciBoZWFkZXIuCj4gLSBEcm9wIHJlZHVuZGFudCBz
dGF0dXMgPSAib2theSIgZnJvbSBzZF9lbW1jX2IuCj4gLSBEcm9wIHRoZSBzZF9lbW1jX2Egb3Zl
cnJpZGUsIHJlZHVuZGFudCBpbiBtYWlubGluZSAodGhlIHEyMHggYmFzZQo+ICBhbHJlYWR5IGRl
ZmF1bHRzIHRvIDUwIE1IejsgdGhlIDEwMCBNSHogY29tZXMgZnJvbSBhbiBBcm1iaWFuLwo+ICBM
aWJyZUVMRUMga2VybmVsIHBhdGNoIG5vdCBwcmVzZW50IHVwc3RyZWFtKS4KPiAtIFJlc2VuZCBh
cyB2NCB3aXRoIHRoZSBzdWJqZWN0IGZpeCBpbiB0aGUgYmluZGluZyBwYXRjaC4KPiAKPiBhcmNo
L2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvTWFrZWZpbGUgICAgICAgICAgfCAgMSArCj4gLi4uL2Ft
bG9naWMvbWVzb24tZ3htLW1hZ2ljc2VlLWM0MDAtcGx1cy5kdHMgIHwgNDAgKysrKysrKysrKysr
KysrKysrKwo+IDIgZmlsZXMgY2hhbmdlZCwgNDEgaW5zZXJ0aW9ucygrKQo+IGNyZWF0ZSBtb2Rl
IDEwMDY0NCBhcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZ3htLW1hZ2ljc2VlLWM0
MDAtcGx1cy5kdHMKPiAKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2lj
L01ha2VmaWxlIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL01ha2VmaWxlCj4gaW5kZXgg
MzY5YzQzNWYwM2Q4Li4xOGZlZWU3YTRkNjggMTAwNjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290
L2R0cy9hbWxvZ2ljL01ha2VmaWxlCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2lj
L01ha2VmaWxlCj4gQEAgLTc2LDYgKzc2LDcgQEAgZHRiLSQoQ09ORklHX0FSQ0hfTUVTT04pICs9
IG1lc29uLWd4bHgtczkwNWwtcDI3MS5kdGIKPiBkdGItJChDT05GSUdfQVJDSF9NRVNPTikgKz0g
bWVzb24tZ3hseC1zOTA1bC14aWFvbWktbWlib3g0LmR0Ygo+IGR0Yi0kKENPTkZJR19BUkNIX01F
U09OKSArPSBtZXNvbi1neG0tZ3QxLXVsdGltYXRlLmR0Ygo+IGR0Yi0kKENPTkZJR19BUkNIX01F
U09OKSArPSBtZXNvbi1neG0ta2hhZGFzLXZpbTIuZHRiCj4gK2R0Yi0kKENPTkZJR19BUkNIX01F
U09OKSArPSBtZXNvbi1neG0tbWFnaWNzZWUtYzQwMC1wbHVzLmR0Ygo+IGR0Yi0kKENPTkZJR19B
UkNIX01FU09OKSArPSBtZXNvbi1neG0tbWVjb29sLWtpaWktcHJvLmR0Ygo+IGR0Yi0kKENPTkZJ
R19BUkNIX01FU09OKSArPSBtZXNvbi1neG0tbWluaXgtbmVvLXU5aC5kdGIKPiBkdGItJChDT05G
SUdfQVJDSF9NRVNPTikgKz0gbWVzb24tZ3htLW5leGJveC1hMS5kdGIKPiBkaWZmIC0tZ2l0IGEv
YXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWd4bS1tYWdpY3NlZS1jNDAwLXBsdXMu
ZHRzIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWd4bS1tYWdpY3NlZS1jNDAw
LXBsdXMuZHRzCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAuLmJh
ZDllMTEyOTc1ZAo+IC0tLSAvZGV2L251bGwKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2Ft
bG9naWMvbWVzb24tZ3htLW1hZ2ljc2VlLWM0MDAtcGx1cy5kdHMKPiBAQCAtMCwwICsxLDQwIEBA
Cj4gKy8vIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiAoR1BMLTIuMCsgT1IgTUlUKQo+ICsvZHRz
LXYxLzsKPiArCj4gKyNpbmNsdWRlICJtZXNvbi1neG0uZHRzaSIKPiArI2luY2x1ZGUgIm1lc29u
LWd4LXAyM3gtcTIweC5kdHNpIgo+ICsjaW5jbHVkZSA8ZHQtYmluZGluZ3MvZ3Bpby9ncGlvLmg+
Cj4gKwo+ICsvIHsKPiArIGNvbXBhdGlibGUgPSAibWFnaWNzZWUsYzQwMC1wbHVzIiwgImFtbG9n
aWMsczkxMiIsICJhbWxvZ2ljLG1lc29uLWd4bSI7Cj4gKyBtb2RlbCA9ICJNYWdpY3NlZSBDNDAw
IFBsdXMiOwo+ICt9Owo+ICsKPiArJmV0aG1hYyB7Cj4gKyBwaHktbW9kZSA9ICJybWlpIjsKPiAr
IHBoeS1oYW5kbGUgPSA8JmludGVybmFsX3BoeT47Cj4gK307Cj4gKwo+ICsmc2RfZW1tY19iIHsK
CiAgICAvKiBtaXRpZ2F0ZSB1bnJlbGlhYmxlIGNhcmQtZGV0ZWN0ICovCgo+ICsgL2RlbGV0ZS1w
cm9wZXJ0eS8gY2QtZ3Bpb3M7CgpUaGVuIGRyb3AgdGhlIGNvbW1lbnQgYmVsb3cgYXMgdGhlIHNh
bWUgaW5mbyBpcyBhdmFpbGFibGUgZnJvbSB0aGUKY29tbWl0IGRlc2NyaXB0aW9uLgoKPiArIC8q
Cj4gKyAqIFRoZSBjYXJkLWRldGVjdCBHUElPIGlzIHVucmVsaWFibGUgb24gdGhpcyBib2FyZCAo
ZWxlY3RyaWNhbCBub2lzZQo+ICsgKiBvbiB0aGUgQ0Qgc2lnbmFsIGNhdXNlcyB0aGUgY2FyZCB0
byBiZSBtaXNzZWQgYXQgYm9vdCksIHNvIHBvbGwgZm9yCj4gKyAqIGNhcmQgcHJlc2VuY2UgaW5z
dGVhZCBvZiByZWx5aW5nIG9uIGhvdHBsdWcgZGV0ZWN0aW9uLgo+ICsgKi8KPiArIGJyb2tlbi1j
ZDsKPiArfTsKPiArCj4gKyZ1YXJ0X0Egewo+ICsgc3RhdHVzID0gIm9rYXkiOwo+ICsgcGluY3Ry
bC0wID0gPCZ1YXJ0X2FfcGlucz4sIDwmdWFydF9hX2N0c19ydHNfcGlucz47Cj4gKyBwaW5jdHJs
LW5hbWVzID0gImRlZmF1bHQiOwo+ICsgdWFydC1oYXMtcnRzY3RzOwo+ICsKPiArIGJsdWV0b290
aCB7Cj4gKyBjb21wYXRpYmxlID0gInFjb20scWNhOTM3Ny1idCI7Cj4gKyBlbmFibGUtZ3Bpb3Mg
PSA8JmdwaW8gR1BJT1hfMTcgR1BJT19BQ1RJVkVfSElHSD47Cj4gKyBtYXgtc3BlZWQgPSA8MjAw
MDAwMD47Cj4gKyBjbG9ja3MgPSA8JndpZmkzMms+Owo+ICsgfTsKPiArfTsKPiAtLSAKPiAyLjk4
LjAKPiAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCg==

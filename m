Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C429606A335
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 09:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OpSpsgFI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5cdren8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eEqd6U3CX8H4e/YVFPCU1okC7pojaSHtnqOcmejYS7s=; b=OpSpsgFI6sp/aIkzjwwv3AKDL5
	2/GV10FbponnnN3GJiFNFmzJtRdJbKniOa0AtBY/spDbv4u1avIEBJ/qIkddejvxbR+YuxKo44yRd
	CCrrXdEEpZVJSq1UHjWsDSvFomm2AVafTBtP7V1mLgaacfDuMrWfmhlYFbYUmhmfcp7a5p9g5X0RM
	9ZFwWfzwgimCJIerLWvq4AgPGLNvaZAkrU6a6SJur3AS/9y6rE95lFQrJxgeEk5taQN3KNULC2Bdo
	P8ip+3L6fbWi3y9PwknEgZkTzX6dC1e2WvWKI4TVk0ikc8cUWoCd4a91CYCw5PPQvlA3Rjwa1TVq7
	tISUqMHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZlo-00000007cfM-0Qn3;
	Mon, 21 Dec 2026 09:33:28 +0000
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZlk-00000007cdC-2dyl
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 09:33:26 +0000
Received: by mail-qv1-xf32.google.com with SMTP id 6a1803df08f44-9247fef930aso1804786d6.1
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 01:33:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845603; cv=none;
        d=google.com; s=arc-20260327;
        b=WEZ3MWwKtP7RWXhyVgSctn/bUtxcn2VqTKVxniDtmImcXvcOHJTtyQrYUxrS9b68Mg
         eZbR5oafCm9jB7wWOU4larz5eOIf0ie34Z7NgdM4y09D/KnA2ETiizLv3vA4n6V314Vo
         uw4i2OQyMReltUKUyeMOxRV4IPXyFIySiHeSovmd+1YF1PHwi341NkytSwmHmfkFRBMT
         UfbF63R6+2UnUlcZwR9anU0wYTRL9HKI92xLmqgx6lPQykOMPvzubIqI3w+al8GfDJ0S
         Hh6AYM0CePX5sMFUpXIUjVlGDtpSBbN48sr99e4xSCarcCMcNxOmjh1bWGbe1TBG91jk
         cIrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        fh=3qUPwjZic+TN2QoB1lm2VhhbE24KOpDSJQAN4dlfoSo=;
        b=THVkOVbB6nhnlZAz4vYtpnd2T4JXYIWFKOjyPEuFaffQnrrHOnXnV3ouEno8Jwn6Wv
         uoenkinC7DDhu/ejOOkoXZo9uXijfjrKxgXPfwh7RgY+Stqn9ntqkL5QidJbWYy08fLA
         k+9luiDoYunkuAcG8sxgsXjVuHRoYPsLJr++x7eduo9dX2JII4E1Kb4R2FDKhjblJQpB
         uAhgOIZyMy6aSK3N9tGm50uXIAtqQwvvtFyWwWVQb8EvgZT44ZsMGR6cHpUqFlpbCGXj
         rm9+fVoxy6HzSNyD8bWU5xMg2ntKgmkkeb7tdhvNIV8t8+9o6Y98ov5AqUhcJrobWTfh
         hPcQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845603; x=1798450403; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=c5cdren8p7wvvZfnZoogyDtBjlxiL14GPIXbOK/zrzxnaIu2vqdulp+fn0f52i5mXA
         fT35t72q/STbugTswEdXEwtlq6rI7ObBxrMhgJbM+pcbgKHjL3iLhTOz4GnVIKV88BXw
         UzWywmspa1qF/ttM016hcVowZHDaorHyitF8sI0v0HOfK9t7QDUJ7DJwhx7leJk9deh7
         AlJGcp1JZigDo0EKfCwy5N5QIKSS0TyRl1AX4EEzsDWrw8T430+mV9ujxzT5YZZ24otS
         kaC1NFrXT+ihn5ZTq6+agk8SwFRXQ3Z+Wv2eclMDBWvbDgKZswJJGH9MOSvjUXZWpFo7
         YNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845603; x=1798450403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=AupuvekvZHt/RpyKOqhhP32iQsG4/momt8sik8FFSaTK2j6hxGq9lZsjRXn0jBwiPJ
         /M8M4tLg1qEU0fwxPfbLUxjYfjly2cBfwiMMGh798YNClBCfEcHo5NsuNeLXcD2iO+T9
         1b8Wwd9Io9Sy//fqdDE0Hn5Ut/3yW9jL2cMDWXP00lx4Mi7bAQzOWTNZYa6DEuhgnZ8q
         /aK93zB7w0DW3r0UPplVPbGuFV1eWTbbrxKmmFJfXQfg1NHWj+bhPjJWmbXLHQ/A2q0I
         ubFER3JPvwIT1aILCYQqh3uSxcXJ+HKOAuQ4yAfo6ejumsd9pk/PWIQ8WqiOUpgzEXmu
         yhGQ==
X-Forwarded-Encrypted: i=1; AL+hErHOJqueHV3PdHQ4Rhgd7ACShrAg+TO+BrrNhADbahOQ8B7Y99+G0fT88rNiVuqhGC7hLS+q3NO59GWXr1bV@lists.infradead.org
X-Gm-Message-State: AB4q+uGy2dHj0szawOrFKLeVHChGUkIHlDHrcb5ikgZx/lx9uu8uuSqf
	rFTrvpsjN2tQfyrR2vR/x6yUp9CG1UfzsRvj2dB3IN5Of5f3emL3ysY6kTDWCE5p0j76Ml8oweT
	OEn3k/JSR0Q/pBQp21cCEKCOPiNGpSRs=
X-Gm-Gg: AZFdTZdZ37Tn8sP0I7avVzNx+jUSTYhJmXENAE7+9KkD8VdjHsRJO5OxrAvRamN4oux
	+Jq2KHE/OVDJxaxuOFmM8knXlkfiyiekCRF33Jl1NGcpzTgxtba+VKSk5ZiUhPuLjglvt5bvuzT
	mQ0jF9GYOGd6Y20qX67dUgkzUkJppHBht5+kmiclkwqVNrD5pGw4Y/GREL0KnO8E7E450+XOv9q
	n2zsX6zqWy2y8B6n/RRILnuo+fQ/NbmoXSo2jaCP9jP0wp1THJug6/UOUahRYXln8+f17eBjE6E
	CntBrhN6vKo5TmNiAoj+RopFRo/BWL7Hf82fLGYeitvQtUwS03kg62mEwvPx/9BnHQJxb8oNr0f
	Ue/WEC5y6rvpwDQwXvDFxFESzImihPQTmcwUjjMAglnHpE+pEsMDCN56Vdw==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr168967026d6.3.1797845602871; Mon, 21 Dec 2026
 01:33:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
In-Reply-To: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 15:03:11 +0530
X-Gm-Features: Aa3M54pQEfijeNaUlKu3dLP4VCwb_CktQPRfnufTFpvTrMftnKgQbWO7ODa2lKY
Message-ID: <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_013324_685545_FA68FC59 
X-CRM114-Status: GOOD (  26.23  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgSmVyb21lLAoKPiBCZWluZyB0aGF0IGNsb3NlIEkgc3VzcGVjdCB0aGUgaXAgYXJlIGFjdHVh
bGx5IHRoZSBzYW1lIGlwLCBqdXN0IG5vdAo+IGRvY3VtZW50ZWQgb3IgaW1wbGVtZW50ZWQgaW4g
dGhlIEFNTCBTREsuIElmIGl0IGlzIG5vdCBuZWNlc3NhcnksIEknZAo+IHByZWZlciB0byBub3Qg
YWRkIGFub3RoZXIgbWF0Y2ggZm9yIHRoaXMuCgpUaGFua3MgZm9yIHBvaW50aW5nIHRoaXMgb3V0
LiBJIG92ZXJzdGF0ZWQgdGhlIGhhcmR3YXJlIGRpZmZlcmVuY2UKaW4gdjEuIEFtbG9naWMncyA1
LjQgU0MyIGNsb2NrIGhlYWRlciBbMV0gb21pdHMgQ0xLQ1RSTF9ERU1PRF9DTEtfQ1RSTCwKd2hp
Y2ggdGhlIFM0IGhlYWRlciBbMl0gZGVmaW5lcyBhdCAweDIwMC4gVGhhdCBkb2Vzbid0IGVzdGFi
bGlzaCB0aGF0CnRoZSByZWdpc3RlciBpcyBhYnNlbnQgaW4gc2lsaWNvbi4KCk15IGNvbmNlcm4g
d2FzIHRoYXQgdGhlIFM0IGRlbW9kdWxhdG9yIGNvcmUgYW5kIGV4dGVybmFsIEFEQyBjbG9ja3MK
Ym90aCBhY2Nlc3MgdGhhdCBvZmZzZXQuIEkgdGVzdGVkIFNDMiB3aXRoIHRob3NlIGNsb2NrcyBv
bWl0dGVkLCBzbwp0aGUgYm9vdCB0ZXN0IGRvZXNuJ3QgdGVsbCB1cyB3aGV0aGVyIHRoZSBmdWxs
IFM0IHRhYmxlIGlzIHNhZmUgdG8gdXNlLgoKVGhlIFBMTCBhbHJlYWR5IHVzZXMgdGhlIFM0IGRh
dGEsIHNvIEkgY2FuIGRyb3AgdGhlIGV4dHJhIGRyaXZlciBtYXRjaAphbmQgdXNlIGFuIFM0IGZh
bGxiYWNrIHRoZXJlLiBGb3IgdGhlIHBlcmlwaGVyYWwgY29udHJvbGxlciBJJ2xsIHdhaXQKZm9y
IEppYW4ncyBpbnB1dCBiZWZvcmUgcG9zdGluZyBhIHJldmlzaW9uLgoKWzFdIGh0dHBzOi8vbmVz
dC1vcGVuLXNvdXJjZS5nb29nbGVzb3VyY2UuY29tL21hbmlmZXN0X3JlcG9zL2tlcm5lbC8rLzM4
MjY5NDRhOTE2MGI2ZTliOGNjODgzZDk2OTZiYzUxNmY0Y2YwMTkvZHJpdmVycy9jbGsvbWVzb24v
c2MyLmgKWzJdIGh0dHBzOi8vbmVzdC1vcGVuLXNvdXJjZS5nb29nbGVzb3VyY2UuY29tL21hbmlm
ZXN0X3JlcG9zL2tlcm5lbC8rLzM4MjY5NDRhOTE2MGI2ZTliOGNjODgzZDk2OTZiYzUxNmY0Y2Yw
MTkvZHJpdmVycy9jbGsvbWVzb24vczQuaCM5MQoKVGhhbmtzLApNYXlhbmsKCk9uIFN1biwgRGVj
IDIwLCAyMDI2IGF0IDg6MTDigK9QTSBKZXJvbWUgQnJ1bmV0IDxqYnJ1bmV0QGJheWxpYnJlLmNv
bT4gd3JvdGU6Cj4KPiBPbiBTYXQgMTkgRGVjIDIwMjYgYXQgMTE6MDIsIE1heWFuayBSYXV0IHZp
YSBCNCBSZWxheSA8ZGV2bnVsbCttc2luZ2gyMTI3LmdtYWlsLmNvbUBrZXJuZWwub3JnPiB3cm90
ZToKPgo+ID4gVGhlIEFtbG9naWMgU0MyIChTOTA1WDQpIHNoYXJlcyB0aGUgUzQgY2xvY2sgcmVn
aXN0ZXIgbGF5b3V0LCBidXQgdGhlCj4gPiBBbWxvZ2ljIDUuNCB2ZW5kb3IgcmVnaXN0ZXIgbWFw
IGZvciBTQzIgbGFja3MgQ0xLQ1RSTF9ERU1PRF9DTEtfQ1RSTAo+ID4gKDB4MjAwKS4gQm90aCB0
aGUgZGVtb2R1bGF0b3IgY29yZSBhbmQgdGhlIGV4dGVybmFsIEFEQyBjbG9jayB1c2UKPiA+IHRo
aXMgcmVnaXN0ZXIgb24gUzQuCj4gPgo+ID4gUmV1c2UgdGhlIFM0IFBMTCBwcm92aWRlciBhbmQg
Y2xvY2sgSURzLiBBIHNlcGFyYXRlIFNDMiBwZXJpcGhlcmFsCj4gPiBjbG9jayB0YWJsZSBvbWl0
cyBib3RoIGNsb2NrIHBhdGhzIGFuZCB0aGUgZGVtb2R1bGF0b3IgYnVzIGdhdGUgd2hpbGUKPiA+
IHByZXNlcnZpbmcgdGhlIElEcyBvZiB0aGUgcmVtYWluaW5nIGNsb2Nrcy4KPiA+Cj4gPiBUaGVz
ZSB0d28gcGF0Y2hlcyBhcHBseSBpbmRlcGVuZGVudGx5IG9mIHRoZSBvdGhlciBTQzIgc2VyaWVz
Lgo+ID4KPiA+IFRlc3Rpbmc6IEJvb3RlZCBuZXh0LTIwMjYxMjE3IHdpdGggdGhlIGNvbWJpbmVk
IFNDMiBhbmQgdGhlcm1hbCBwYXRjaGVzCj4gPiBvbiBhIEppbyBKTVNDMjAwQSAoUzkwNVg0KSBp
bnRvIERlYmlhbiAxMy4KPiA+IGVNTUMgcmFuIGF0IDUwIE1IeiBhbmQgU0RJTyBlbnVtZXJhdGVk
IGluIFNEUjEwNCBtb2RlLiBUaGUgY2xvY2sKPiA+IGxpc3QgY29udGFpbmVkIG5laXRoZXIgZGVt
b2R1bGF0b3Igbm9yIEFEQyBleHRlcm5hbCBjbG9ja3MuCj4gPgo+ID4gVG9vbCB1c2U6IENsYXVk
ZSAoQW50aHJvcGljKSBhbmQgR1BUIChPcGVuQUkpIGFzc2lzdGVkIHdpdGggcG9ydGluZywKPiA+
IGJ1aWxkcywgaGFyZHdhcmUgdGVzdHMgYW5kIGRyYWZ0aW5nIHRoZXNlIG5vdGVzLgo+Cj4gQmVp
bmcgdGhhdCBjbG9zZSBJIHN1c3BlY3QgdGhlIGlwIGFyZSBhY3R1YWxseSB0aGUgc2FtZSBpcCwg
anVzdCBub3QKPiBkb2N1bWVudGVkIG9yIGltcGxlbWVudGVkIGluIHRoZSBBTUwgU0RLLiBJZiBp
dCBpcyBub3QgbmVjZXNzYXJ5LCBJJ2QKPiBwcmVmZXIgdG8gbm90IGFkZCBhbm90aGVyIG1hdGNo
IGZvciB0aGlzLgo+Cj4gSmlhbiwgY291bGQgeW91IGNvbW1lbnQgb24gdGhpcyBwbGVhc2UgPwo+
Cj4gPgo+ID4gLS0tCj4gPiBNYXlhbmsgUmF1dCAoMik6Cj4gPiAgICAgICBkdC1iaW5kaW5nczog
Y2xvY2s6IGFtbG9naWM6IEFkZCBTQzIgUExMIGFuZCBwZXJpcGhlcmFscyBjbG9jayBjb250cm9s
bGVycwo+ID4gICAgICAgY2xrOiBtZXNvbjogczQ6IEFkZCBTQzIgc3VwcG9ydAo+ID4KPiA+ICAu
Li4vY2xvY2svYW1sb2dpYyxzNC1wZXJpcGhlcmFscy1jbGtjLnlhbWwgICAgICAgICB8ICAgNCAr
LQo+ID4gIC4uLi9iaW5kaW5ncy9jbG9jay9hbWxvZ2ljLHM0LXBsbC1jbGtjLnlhbWwgICAgICAg
IHwgICA0ICstCj4gPiAgZHJpdmVycy9jbGsvbWVzb24vczQtcGVyaXBoZXJhbHMuYyAgICAgICAg
ICAgICAgICAgfCAyNDMgKysrKysrKysrKysrKysrKysrKysrCj4gPiAgZHJpdmVycy9jbGsvbWVz
b24vczQtcGxsLmMgICAgICAgICAgICAgICAgICAgICAgICAgfCAgIDQgKwo+ID4gIDQgZmlsZXMg
Y2hhbmdlZCwgMjUzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gPiAtLS0KPiA+IGJh
c2UtY29tbWl0OiA0ZWM2YmM4MGNjZTE1MzRmZTAyYWQxMGYwMzFhNDc5NTJiN2FmZmE3Cj4gPiBj
aGFuZ2UtaWQ6IDIwMjYxMjE5LXNjMi1jbGstYzNjMTZkZjY2N2Y3Cj4gPgo+ID4gQmVzdCByZWdh
cmRzLAo+ID4gLS0KPiA+IE1heWFuayBSYXV0IDxtc2luZ2gyMTI3QGdtYWlsLmNvbT4KPiA+Cj4g
Pgo+ID4KPiA+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
Cj4gPiBsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAo+ID4gbGludXgtYW1sb2dpY0BsaXN0cy5p
bmZyYWRlYWQub3JnCj4gPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2xpbnV4LWFtbG9naWMKPgo+IC0tCj4gSmVyb21lCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51
eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

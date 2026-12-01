Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB10C606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0HoPGs6j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYbmrFcE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Hm8dHS8q61Q/dn3IGuRBv6zE5uAyULnwKlf9T3okJ2c=; b=0HoPGs6j4cc8DDqBYWA3asCfOI
	dQLDlmvij4MMlEq2u9IBpz+jdFla7Pp0/SdmgI7wb8C+V56ZxHei+luDMm1iT8CiYe71N+qk8R0I1
	ikF4hJ+SkUfGbc6VFR7FpqhQ7BCWkRpjEAo9MEUl6/73a4oIXEMUMfQ4fOzDSERIn96/7hew8LGIh
	TF5+ZFOGjJLTgTImn7Rd30Ocb/5MsmfogdJRP4AMMvIzSCR1zI7hMKC6B0yToq1v609qYTQv1IA0w
	h0Nd0eStWtzLeE1nZ3RFahXe/bTt+GrmQa08C1cq/yhSjCcFHXhh37tmIzcA65ZQdiTqvewy7rcfb
	aq+nY4mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUSD-00000009NBj-3PNz;
	Tue, 01 Dec 2026 20:27:57 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUSB-00000009NBR-49DN;
	Tue, 01 Dec 2026 20:27:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 168A461364;
	Tue,  1 Dec 2026 20:27:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7348C1F00893;
	Tue,  1 Dec 2026 20:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156874;
	bh=NFUTR9pq76qcZvRby2NGMOP1Kw+P/A9AJ4MuMEMBAKI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZYbmrFcEfBkMEpJ3IQtZxWmxwtVsuKjcRzQRn+4iYttvfww7pBmdJ3sLBYW2k/lcb
	 c2IuVlXuNnnNVX0wcobtmv/9fgSXtu0DOzns8s+6y68+BzJZjLgpProkIc3xnn5FiN
	 m8mUtGv6wvyjtnWfY0JPTPiyIKFnYTjJEVsrP8L4/D7WohoGr3cACcL3qz0uJS7T2g
	 efMXe0rub+3vRzPRFgSFqFGJqHvpXOfJiFQyyFQ8bIOgh/Fo7+NcKku7aaklSmVQKL
	 VlesfUZeQ9dzuyOyLvJFJLOXR02+G0i7r3zt2apJc9UVMvcTTXkJ1YedfoDHP1ALX/
	 duoNMlZP+2cUg==
Message-ID: <sashiko-outbox-244202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add #phy-cells
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
Date: Tue, 01 Dec 2026 20:27:54 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHNvYzog
YW1sb2dpYzogbWlzc2luZyBwaHkgY29uc3RyYWludCBmb3IgZ3hiYiBhbmQKICBneGwgY29tcGF0
aWJsZXMKLS0KCmNvbW1pdCBlYTZhZDliNDM4MWMzY2U4MWIzYjlmN2M3MWFmMzI2ZDQwMTBmZDAz
CkF1dGhvcjogUm9uYWxkIENsYXZlYXUgPGxpbnV4LWtlcm5lbC1kZXZAYWxpZWwuZnI+CgpkdC1i
aW5kaW5nczogc29jOiBhbWxvZ2ljOiBtZXNvbi1neC1oaGktc3lzY3RybDogQWRkICNwaHktY2Vs
bHMKClRoaXMgY29tbWl0IGFkZHMgdGhlICNwaHktY2VsbHMgcHJvcGVydHkgYW5kIFNvQy1zcGVj
aWZpYyBISEkgc3lzdGVtCmNvbnRyb2xsZXIgY29tcGF0aWJsZXMgZm9yIEdYQkIsIEdYTCwgYW5k
IEcxMkEgc28gdGhlIHN5c3RlbSBjb250cm9sbGVyCmNhbiBhY3QgYXMgdGhlIEhETUkgVFggUEhZ
IHByb3ZpZGVyLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL3NvYy9hbWxvZ2ljL2FtbG9naWMsbWVzb24tZ3gtaGhpLXN5c2N0cmwueWFtbCBiL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zb2MvYW1sb2dpYy9hbWxvZ2ljLG1lc29uLWd4
LWhoaS1zeXNjdHJsLnlhbWwKPiBpbmRleCAyODVlZGFjNGMwODIxLi5mMjc3ZTIyYTk4ZmZlIDEw
MDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9zb2MvYW1sb2dp
Yy9hbWxvZ2ljLG1lc29uLWd4LWhoaS1zeXNjdHJsLnlhbWwKPiArKysgYi9Eb2N1bWVudGF0aW9u
L2RldmljZXRyZWUvYmluZGluZ3Mvc29jL2FtbG9naWMvYW1sb2dpYyxtZXNvbi1neC1oaGktc3lz
Y3RybC55YW1sCgpbIC4uLiBdCgo+IEBAIC04MCwxMiArOTMsMTQgQEAgYWxsT2Y6Cj4gIAo+ICAg
ICAgICAgIHBvd2VyLWNvbnRyb2xsZXI6IGZhbHNlCj4gICAgICAgICAgcGh5OiBmYWxzZQo+ICsg
ICAgICAgICIjcGh5LWNlbGxzIjogZmFsc2UKPiAgCj4gICAgLSBpZjoKPiAgICAgICAgcHJvcGVy
dGllczoKPiAgICAgICAgICBjb21wYXRpYmxlOgo+ICAgICAgICAgICAgY29udGFpbnM6Cj4gICAg
ICAgICAgICAgIGVudW06Cj4gKyAgICAgICAgICAgICAgLSBhbWxvZ2ljLG1lc29uLWcxMmEtaGhp
LXN5c2N0cmwKPiAgICAgICAgICAgICAgICAtIGFtbG9naWMsbWVzb24tZ3gtaGhpLXN5c2N0cmwK
PiAgICAgIHRoZW46Cj4gICAgICAgIHByb3BlcnRpZXM6CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxk
IGFtbG9naWMsbWVzb24tZ3hiYi1oaGktc3lzY3RybCBhbmQgYW1sb2dpYyxtZXNvbi1neGwtaGhp
LXN5c2N0cmwKYWxzbyBjb25zdHJhaW4gdGhlIHBoeSBjaGlsZCBub2RlIGluIGFsbE9mPwoKVG9w
LWxldmVsIHByb3BlcnRpZXMgZGVmaW5lcyBwaHkgYXMgYSBiYXJlIHR5cGU6IG9iamVjdCwgYW5k
IGV2ZXJ5IG90aGVyCmNvbXBhdGlibGUgZWl0aGVyIGNvbnN0cmFpbnMgaXQgdG8gYSBQSFkgc2No
ZW1hIG9yIHNldHMgcGh5OiBmYWxzZS4KTGVhdmluZyB0aGUgbmV3IEdYQkIgYW5kIEdYTCBjb21w
YXRpYmxlcyBvdXQgb2YgYm90aCBydWxlcyBhbGxvd3MKYXJiaXRyYXJ5IHVudmFsaWRhdGVkIHBo
eSBjaGlsZCBub2RlcyB1bmRlciB0aG9zZSBzeXN0ZW0gY29udHJvbGxlcnMuCgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAxLW1l
c29uLWRybS1jcmVhdGUtaGRtaXR4LXBoeS12Ni0wLTVjY2RmNTdhNmNmNUBhbGllbC5mcj9wYXJ0
PTIKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89E3606A682
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R3NMm9l6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oCPyhKsJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=176AFvqVXLbRXgDGM1zmjb0Ptusssnd+hnDGLuKuP+Y=; b=R3NMm9l6NwvuCQL8cOl1Wc7hlp
	sJllOBiRh8Bex48LcJ0L2lRM6uBTZS2thYmZPl3hhvgujotcNG2w8grpzbDLP4ilyuihfl7UPf8Cv
	cWljjsD+NLjCA08Ig1otBtAJ4SVlMGmP39z3RGaQRikUHzm6xOyEekkjMZCGKJCyQsNPtF9C8Z2A6
	5vCI9FH/apdsu5ATzItwPg+hj5IbqvLXrtMWH3k5MExqBqfMGN5HeVYOeDtZqusIhJQGn0KMTe8ef
	/bAs0wYfwZ9wIRD97x4A7s5aZxQ+d4aGEobLhdOP81gACV/z2aRfJf8pmbQ9eI5s+lrbq0latKEwo
	nsJUEhLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgjM-00000004Zw9-0OGc;
	Sun, 13 Dec 2026 10:23:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgjL-00000004Zvz-1NmZ;
	Sun, 13 Dec 2026 10:22:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF3A9605E3;
	Sun, 13 Dec 2026 10:22:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4A871F01562;
	Sun, 13 Dec 2026 10:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157378;
	bh=LvM9p+ZpjIHnlNiiwAAi8h+BkBV2IR7fg19AR8aSf74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oCPyhKsJP+wt5zoQToLCCIR9vUCDOxHEE8JgkBTUCOCVr9XuRaM+WzMyZKqHoB29M
	 LIJJMlqtEBKCWh6cKwXe/B4mg6bg/i1SJB5axGErMVxVglKLnKDCCijt07hNbmjiQB
	 SopShyv/1ZVbItV9ds8JjSHkeXy2GnmylxLSMk6+IdGE7uC7WAfDp9LzFee4lefA4D
	 oKGYJaxsRLY1eu5BhluhWuwrhs1PU/iybjKN+eys+3RjUQUAGOIWFKHDWkDUhG70Lb
	 dnqusEobFe5f7CtPHfmwc3ZAvjoWnWtUoky0kTR49uM/n6wOjmMo8NH9nBHesE0lh8
	 V2g+XSWG4Y5WA==
Message-ID: <sashiko-outbox-266629@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable
 HDMI
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-19-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-19-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:22:57 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogbGludXgs
Y21hIDI1NiBNaUIgc2l6ZSBmYWlscyBhbGlnbm1lbnQgY2hlY2sgb24gNjRLCiAgcGFnZSBrZXJu
ZWxzCi0tCgpjb21taXQgN2MxZTY2MGMzYTY0MjA5N2I2YTIxZjg5MDJmODJiODIwMmZiNTBkZgpB
dXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4KCmFybTY0OiBkdHM6IGFtbG9n
aWM6IHQ3OiBraGFkYXMtdmltNDogZW5hYmxlIEhETUkKClRoaXMgY29tbWl0IGVuYWJsZXMgdGhl
IEhETUkgb3V0cHV0IG9uIHRoZSBLaGFkYXMgVklNNCBib2FyZCBhbmQgYWRkcyBhCjI1NiBNaUIg
ZGVmYXVsdCBDTUEgcmVzZXJ2ZWQtbWVtb3J5IHJlZ2lvbiBiZWxvdyA0IEdpQi4KCj4gZGlmZiAt
LWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3LWEzMTFkMi1raGFk
YXMtdmltNC5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy10Ny1hMzEx
ZDIta2hhZGFzLXZpbTQuZHRzCj4gaW5kZXggOTFmODFmNzk0OWJmOC4uNzQwOWYzYjUxZDg5MiAx
MDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy10Ny1hMzEx
ZDIta2hhZGFzLXZpbTQuZHRzCj4gKysrIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2Ft
bG9naWMtdDctYTMxMWQyLWtoYWRhcy12aW00LmR0cwo+IEBAIC00Myw2ICs0MywxNSBAQCBzZWNt
b25fcmVzZXJ2ZWRfYmwzMjogc2VjbW9uQDUzMDAwMDAgewo+ICAJCQlyZWcgPSA8MHgwIDB4MDUz
MDAwMDAgMHgwIDB4MjAwMDAwMD47Cj4gIAkJCW5vLW1hcDsKPiAgCQl9Owo+ICsKPiArCQlsaW51
eCxjbWEgewo+ICsJCQljb21wYXRpYmxlID0gInNoYXJlZC1kbWEtcG9vbCI7Cj4gKwkJCXJldXNh
YmxlOwo+ICsJCQlzaXplID0gPDB4MCAweDEwMDAwMDAwPjsKPiArCQkJYWxpZ25tZW50ID0gPDB4
MCAweDQwMDAwMD47Cj4gKwkJCWFsbG9jLXJhbmdlcyA9IDwweDAgMHgwIDB4MCAweGUwMDAwMDAw
PjsKPiArCQkJbGludXgsY21hLWRlZmF1bHQ7Cj4gKwkJfTsKPiAgCX07CgpbU2V2ZXJpdHk6IExv
d10KQ2FuIHRoaXMgMjU2IE1pQiBsaW51eCxjbWEgcmVnaW9uIGZhaWwgdG8gaW5pdGlhbGl6ZSBv
biBrZXJuZWxzIGJ1aWx0IHdpdGgKQ09ORklHX0FSTTY0XzY0S19QQUdFUz8KCldpdGggQ09ORklH
X0FSTTY0XzY0S19QQUdFUyBhbmQgdGhlIGRlZmF1bHQgQ09ORklHX1BBR0VfQkxPQ0tfTUFYX09S
REVSIG9mCjEzLCBDTUFfTUlOX0FMSUdOTUVOVF9CWVRFUyBpcyA1MTIgTWlCLiAgcm1lbV9jbWFf
dmFsaWRhdGUoKSBwcm9tb3RlcyB0aGUKYWxpZ25tZW50IHRvIDUxMiBNaUIgd2l0aG91dCBhZGp1
c3Rpbmcgc2l6ZSwgc28gcm1lbV9jbWFfc2V0dXAoKSByZWplY3RzIHRoZQoweDEwMDAwMDAwIHNp
emUgd2l0aCAtRUlOVkFMIG9uIGl0cyBJU19BTElHTkVEKCkgY2hlY2suCgpmZHRfaW5pdF9yZXNl
cnZlZF9tZW1fbm9kZSgpIHRoZW4gZnJlZXMgdGhlIHJlc2VydmF0aW9uIGFuZCBsZWF2ZXMKZG1h
X2NvbnRpZ3VvdXNfZGVmYXVsdF9hcmVhIE5VTEwuICBJZiBDT05GSUdfQ01BX1NJWkVfTUJZVEVT
IGlzIDAgYW5kIG5vCmNtYT0gYm9vdCBwYXJhbWV0ZXIgaXMgc2V0LCBubyBkZWZhdWx0IENNQSBw
b29sIGlzIGNyZWF0ZWQgZm9yIEhETUkgZGlzcGxheQphbGxvY2F0aW9ucy4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTMxMDA0
MjEuOTA3Nzk5LTEtdGFudXJlQGxpbnV4LmNvbT9wYXJ0PTE4CgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAps
aW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

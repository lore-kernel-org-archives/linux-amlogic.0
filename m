Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C22ED606A681
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 06:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t9vbG3Ru;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/lH2dWN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kYxvkOqD5hTyGlJiGzyLg3YhV7Vq0MbwlnFbVfOdmyY=; b=t9vbG3Ruqob23Osk7ef9LQRCSQ
	w8kNjhhsOQ+sMRPrm+hYh9Q+PnpBoI9F8UgMAGQrJBN3LWCV5hyDQs+DBR4O2FotzUHMId+//oa2x
	eDoJ2EhxnYsHDMfkZDvehvKaikhFFgNsYUa1UH9iI9+VKbxKNkIkbiDf0ZSDiTChX5GJ9zJTduQhc
	aKIAZwFSn5XrmvMhN9zCi5rNmY/A682dUZ5xxcCHYSh08V7grFv2A/7y4KJvFm9xCY+wQe2L+rBjK
	i+kdfmQUJdQTh2kPIvxNpwyZzhxtSHFacU+FyhnPE1QzsxY5WjBho2WBhQ6x7fnUIGF/tksStRp+m
	AUxbzlLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4yh-0000000Fqxg-0C9R;
	Thu, 17 Dec 2026 06:28:35 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe4yf-0000000FqxH-1XTc
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 06:28:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8999161202;
	Thu, 17 Dec 2026 06:28:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3E91F01565;
	Thu, 17 Dec 2026 06:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797488912;
	bh=UbsxxH6c+hjgNJpfnPuhl275qdrp1LIhYS/dRPxnFoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j/lH2dWNvPUTL8eGHZkBeVGD4CfM0v4iJinIdGPcxwchwF+Yp8PWEVdJO4a/qBrD/
	 B3hEKDfwnqhjUAUwhNWmi+h+3HWCL77cgwrRio0Me3RzGJ+T6/E0MsnvCM0dLSGksl
	 +2Hq+aTtJVt5nSDDBIhFbSQZazfh+pyPayktkHe+kRMo+ZNrr+ytiqxS9aJB6JqJ2O
	 sOCA6cJZMK5l702peGx4PYb/q3+NKYegMwntCtlXwo68ySLCoy2HcdQMRYLgx7X7LH
	 WIPlPDhE/qH5Ufw2FGX8EIsHs4QNSXJN0T9YdMc74TkqjfYZdOrSBOreOiSqnrKZjZ
	 9voY970LMSEkw==
Message-ID: <sashiko-outbox-274605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a
 firmware suspend
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:28:31 +0000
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogbWVzb246IGcx
MmE6IEcxMkIgY3B1YiBjbG9ja3Mgc2tpcHBlZCBvbiBhYm9ydGVkIHN1c3BlbmQKICBvciBoaWJl
cm5hdGUKLSBbTWVkaXVtXSBjbGs6IG1lc29uOiBnMTJhOiBub24tcmF3IHJlZ21hcCBzcGlubG9j
ayBpbiBzeXNjb3JlCiAgY2FsbGJhY2tzIG9uIFBSRUVNUFRfUlQKLS0KCmNvbW1pdCA3ZTEwOTFk
MTRkN2FlYjNjMGY3Yjk1NWZlZTBlZTVkYjRmMWZlOGE5CkF1dGhvcjogSWdvciBWZWxrb3YgPGlh
dkBpYXYubHY+CgpjbGs6IG1lc29uOiBnMTJhOiByZXN0b3JlIHRoZSBDUFUgY2xvY2tzIGFmdGVy
IGEgZmlybXdhcmUgc3VzcGVuZAoKVGhpcyBwYXRjaCBzYXZlcyB0aGUgRzEyQS9HMTJCIENQVSBj
bG9jayBhbmQgc3lzX3BsbC9zeXMxX3BsbCBjb250cm9sCnJlZ2lzdGVycyBvbiBzdXNwZW5kIGFu
ZCByZXN0b3JlcyB0aGVtIGFmdGVyIGEgZmlybXdhcmUgcmVzdW1lLCB1c2luZyBzeXNjb3JlCmNh
bGxiYWNrcyBmb3IgdGhlIGJvb3QgY2x1c3RlciBhbmQgbm9pcnEgUE0gY2FsbGJhY2tzIGZvciB0
aGUgRzEyQiBBNzMKY2x1c3Rlci4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL2cx
MmEuYyBiL2RyaXZlcnMvY2xrL21lc29uL2cxMmEuYwo+IGluZGV4IGJlZWQ2MTBlNGE4MjUuLjBl
M2MwMWU5NmNlY2UgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vZzEyYS5jCj4gKysr
IGIvZHJpdmVycy9jbGsvbWVzb24vZzEyYS5jCgpbIC4uLiBdCgo+IEBAIC0xODIwLDggKzE4Mjcs
MTg3IEBAIHN0YXRpYyBpbnQgZzEyYV9zeXNfcGxsX25vdGlmaWVyX2NiKHN0cnVjdCBub3RpZmll
cl9ibG9jayAqbmIsCgpbIC4uLiBdCgo+ICtzdGF0aWMgaW50IGcxMmFfY3B1X2Nsa19zdXNwZW5k
KHZvaWQgKmRhdGEpCj4gK3sKPiArCXN0cnVjdCBnMTJhX3N5c19wbGxfbmJfZGF0YSAqbmJfZGF0
YSA9IGRhdGE7Cj4gKwlzdHJ1Y3QgY2xrX3JlZ21hcCAqY3B1ID0gdG9fY2xrX3JlZ21hcChuYl9k
YXRhLT5jcHVfY2xrKTsKPiArCXN0cnVjdCBjbGtfcmVnbWFwICpwbGwgPSB0b19jbGtfcmVnbWFw
KG5iX2RhdGEtPnN5c19wbGwpOwo+ICsJaW50IHJldDsKPiArCj4gKwlyZXQgPSByZWdtYXBfcmVh
ZChjcHUtPm1hcCwgY2xrX2dldF9yZWdtYXBfbXV4X2RhdGEoY3B1KS0+b2Zmc2V0LAo+ICsJCQkg
ICZuYl9kYXRhLT5zYXZlZF9jcHVfY250bCk7Cj4gKwlpZiAocmV0KQo+ICsJCXJldHVybiByZXQ7
Cj4gKwo+ICsJcmV0dXJuIHJlZ21hcF9yZWFkKHBsbC0+bWFwLCBjbGtfZ2V0X3JlZ21hcF9kaXZf
ZGF0YShwbGwpLT5vZmZzZXQsCj4gKwkJCSAgICZuYl9kYXRhLT5zYXZlZF9wbGxfY250bCk7Cj4g
K30KCltTZXZlcml0eTogTWVkaXVtXQpDYW4gdGhlc2UgcmVnbWFwIGFjY2Vzc2VzIG9uIGNwdS0+
bWFwIGFuZCBwbGwtPm1hcCBzbGVlcCBpbiBzeXNjb3JlIGNvbnRleHQKb24gQ09ORklHX1BSRUVN
UFRfUlQ/CgpnMTJhX2NwdV9jbGtfc3VzcGVuZCgpIGFuZCBnMTJhX2NwdV9jbGtfcmVzdW1lKCkg
cnVuIGFzIHN5c2NvcmUgY2FsbGJhY2tzCndpdGggaGFyZCBJUlFzIGRpc2FibGVkLCBhbmQgYm90
aCBhY2Nlc3MgdGhlIHNoYXJlZCBISEkgc3lzY29uIHJlZ21hcCAoYWxzbwp1c2VkIGJ5IG90aGVy
IGNsb2NrcyBhbmQgbWVzb24tZzEyYS1wd3JjKS4KCkJlY2F1c2Ugc3lzY29uX3JlZ21hcF9jb25m
aWcgbGVhdmVzIHVzZV9yYXdfc3BpbmxvY2sgZmFsc2UsIHJlZ21hcF9pbml0X21taW8oKQp1c2Vz
IGEgcmVndWxhciBzcGlubG9ja190IHZpYSByZWdtYXBfbG9ja19zcGlubG9jaygpLCB3aGljaCBp
cyBhIHNsZWVwYWJsZQpydF9tdXRleCBvbiBDT05GSUdfUFJFRU1QVF9SVC4KCklmIGFub3RoZXIg
dGhyZWFkIGlzIHByZWVtcHRlZCB3aGlsZSBob2xkaW5nIHRoYXQgbG9jayBiZWZvcmUKYXJjaF9z
dXNwZW5kX2Rpc2FibGVfaXJxcygpLCBjb250ZW50aW9uIGluIHN5c2NvcmVfc3VzcGVuZCgpIHJl
YWNoZXMKcnRsb2NrX3Nsb3dsb2NrX2xvY2tlZCgpLCByZS1lbmFibGluZyBoYXJkIElSUXMgYW5k
IHNsZWVwaW5nIGluCnNjaGVkdWxlX3J0bG9jaygpLCB3aGljaCB2aW9sYXRlcyBzeXNjb3JlIHJ1
bGVzIGFuZCByaXNrcyBhIGhhbmcgb3IgZGVhZGxvY2suCgpbIC4uLiBdCgo+ICtzdGF0aWMgdm9p
ZCBnMTJhX2NwdV9jbGtfcmVzdW1lKHZvaWQgKmRhdGEpCj4gK3sKClsgLi4uIF0KCj4gKwkvKiBP
bmx5IHRoZSBzdXNwZW5kIGZpcm13YXJlIHJlcHJvZ3JhbXMgdGhlIENQVSBjbG9ja3MgKi8KPiAr
CWlmICghcG1fcmVzdW1lX3ZpYV9maXJtd2FyZSgpKQo+ICsJCXJldHVybjsKCltTZXZlcml0eTog
TWVkaXVtXQpDYW4gdGhpcyBlYXJseSByZXR1cm4gbGVhdmUgdGhlIEcxMkIgQTczIGNsdXN0ZXIg
b24gZmlybXdhcmUtcmVwcm9ncmFtbWVkCmNsb2NrcyBhZnRlciBhbiBhYm9ydGVkIHN1c3BlbmQt
dG8tUkFNPwoKSW4gc3VzcGVuZF9lbnRlcigpLCBkcG1fc3VzcGVuZF9ub2lycSgpIHNhdmVzIGNw
dWJfY2xrIGFuZCBzeXNfcGxsIGJlZm9yZQpwbV9zbGVlcF9kaXNhYmxlX3NlY29uZGFyeV9jcHVz
KCkgb2ZmbGluZXMgdGhlIEE3MyBjbHVzdGVyLiAgSWYgc3VzcGVuZCBhYm9ydHMKYmVmb3JlIHBz
Y2lfc3lzdGVtX3N1c3BlbmRfZW50ZXIoKSwgc3VjaCBhcyBvbiBhIHBlbmRpbmcgd2FrZXVwIGlu
dGVycnVwdCBpbgpzeXNjb3JlX3N1c3BlbmQoKSwgcG1fcmVzdW1lX3ZpYV9maXJtd2FyZSgpIHN0
YXlzIGZhbHNlLgoKVW53aW5kaW5nIHN0aWxsIHJ1bnMgcG1fc2xlZXBfZW5hYmxlX3NlY29uZGFy
eV9jcHVzKCksIHNvIGZpcm13YXJlIHJlcHJvZ3JhbXMKdGhlIEE3MyBjbG9ja3Mgb24gQ1BVX09O
IHdoaWxlIGcxMmFfY2xrY19yZXN1bWVfbm9pcnEoKSBza2lwcyByZXN0b3JpbmcgdGhlbS4KVGhh
dCBsZWF2ZXMgdGhlIGNsdXN0ZXIgb3V0IG9mIHN5bmMgd2l0aCBDQ0YsIGNhdXNpbmcgc2V2ZXJl
IHNsb3dkb3duIG9yIGEKaGFuZyBvbiB0aGUgbmV4dCBPUFAgc3dpdGNoIGlmIHN5c19wbGwgc3Rh
eXMgZGlzYWJsZWQuCgpIaWJlcm5hdGlvbiBzbmFwc2hvdCBjcmVhdGlvbiBpbiBjcmVhdGVfaW1h
Z2UoKSBhbHNvIGN5Y2xlcyBzZWNvbmRhcnkgQ1BVcyB2aWEKUE1TR19GUkVFWkUgYW5kIFBNU0df
VEhBVyB3aXRob3V0IHNldHRpbmcgcG1fcmVzdW1lX3ZpYV9maXJtd2FyZSgpLCBhbmQKZzEyYV9j
bGtjX3BtX29wcyBvbWl0cyBmcmVlemVfbm9pcnEsIHRoYXdfbm9pcnEsIHBvd2Vyb2ZmX25vaXJx
LCBhbmQKcmVzdG9yZV9ub2lycS4KClNpbmNlIGcxMmFfY3B1X2Nsa19yZXN1bWUoKSBhbHJlYWR5
IGNvbXBhcmVzIHRoZSBsaXZlIHJlZ2lzdGVycyBhZ2FpbnN0IHRoZQpzYXZlZCB2YWx1ZXMsIHRo
ZSBub2lycSBwYXRoIGNvdWxkIHJlc3RvcmUgdW5jb25kaXRpb25hbGx5IGFuZCB3aXJlIHRoZQpo
aWJlcm5hdGlvbiBub2lycSBjYWxsYmFja3MuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0
cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE3LWI0LWcxMmEtY3B1LWNsay1yZXN1
bWUtdjEtMS02YTQ4MzE5ZTM1MTRAaWF2Lmx2P3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGlu
dXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

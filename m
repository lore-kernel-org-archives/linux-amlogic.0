Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C3B606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 20:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dBQiBTsT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oz2XeSW1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Y2jlGPv1NsxtYaljg99D12QZVNyvWbpAsRWETnpWQEE=; b=dBQiBTsTx2KH30vsn0YzJ/Zp77
	gIRbwq8sI6MX22Ek73TIQta+G8yybC7AjAW3ceW1SDCy4dSMWvNmQd9IAcDYnWo89sZSg8qB/9lge
	QpQOqdbrrgY0neBnmug9G3rQRCzcvj67pIYSrCZb+KjEtnMdeMnbsmxg3ClhzmqU5UrIqy4Dg4S89
	KGMjONZqrlsnf4g+hXwCuQAl07+gC7vHsDuPNogyCloOWRE580ASc+lZPuQinq2f/t3Sn7Ycup68Z
	VnfNgvy/37RiYOuQBhOtIwESEicoHrOBQ1ml/VEiThobyPKh03PaxAT5dqzHoY4Xk58G1p5zpXaRj
	LzargF2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUOB-00000009MWP-26lv;
	Tue, 01 Dec 2026 20:23:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUOA-00000009MWF-13bP;
	Tue, 01 Dec 2026 20:23:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A6393436D2;
	Tue,  1 Dec 2026 20:23:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DAA31F008A0;
	Tue,  1 Dec 2026 20:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156625;
	bh=jFvAt8fESCLM/AQ9YDMM8VVPTUwSWIYteEa0sRhwx3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oz2XeSW10IX1sD2Jds9nOglF3tqWNPiIze7TprnP9giAmX4wZeBP+6CsrwuVvR4ii
	 IfTqZVBWaCGik2HIV5jkVMUMgyUhKzD4g5Hl8mfafrQ11ZdnJQrPmfV6RguCpKuid0
	 FlHen1s2XFAFxYcUHPs7UWMf3RliPa/tILyrH1Q1YVVKw9/1NMahHuRIRG6nrA5prj
	 g00WiZkG0VAnVoh12XrV1R4Rftg643YSg7yYxokc6gDuORFcueLEMGW22hQ0Jipd0i
	 vD8sVw9+5UBDN+cFxq7WeyZTrQfy9YUk1rnyd/IiVDMP3EvSy7OdX+/lDQfjhm/+p9
	 cPsVEfKk4jpGw==
Message-ID: <sashiko-outbox-244185@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 13/13] arm64: dts: amlogic: Add HDMI TX PHY node for
 GXL
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-13-5ccdf57a6cf5@aliel.fr>
Date: Tue, 01 Dec 2026 20:23:44 +0000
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogYW1sb2dp
YzogY29tbWl0IG1lc3NhZ2UgZG9lcyBub3QgbWF0Y2gKICBtZXNvbi1neGwuZHRzaSBjaGFuZ2Vz
Ci0tCgpjb21taXQgMzQ5MGJmN2E0ZWRmZjk0YWUxZTI0YzRkYjgyZTY5ZDU4ZTQ2MWVhYQpBdXRo
b3I6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgoKPiBhcm02NDog
ZHRzOiBhbWxvZ2ljOiBBZGQgSERNSSBUWCBQSFkgbm9kZSBmb3IgR1hMCj4KPiBEZXNjcmliZSB0
aGUgSERNSSBUWCBQSFkgYXMgYSBjaGlsZCBvZiB0aGUgSEhJIHN5c3RlbSBjb250cm9sbGVyLCB3
aXRoCj4gdGhlIGFtbG9naWMsbWVzb24tZ3hsLWhkbWktdHgtcGh5IGNvbXBhdGlibGUgYW5kIHJl
ZmVyZW5jZQo+IGl0IGZyb20gdGhlIEhETUkgVFggbm9kZSB0aHJvdWdoICJwaHlzIi4KPgo+IFNp
Z25lZC1vZmYtYnk6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVsLmZyPgoK
PiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWd4bC5kdHNp
IGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWd4bC5kdHNpCj4gaW5kZXggZjI1
N2ZlMzg2MGY3OC4uYmZmNGZlZDI5YzUzNyAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0L2Jvb3Qv
ZHRzL2FtbG9naWMvbWVzb24tZ3hsLmR0c2kKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2Ft
bG9naWMvbWVzb24tZ3hsLmR0c2kKPiBAQCAtMzI4LDYgKzMyOCw3IEBAICZoZG1pX3R4IHsKPiAg
CQkgPCZjbGtjIENMS0lEX0dDTEtfVkVOQ0lfSU5UMD47Cj4gIAljbG9jay1uYW1lcyA9ICJpc2Zy
IiwgImlhaGIiLCAidmVuY2kiOwo+ICAJcG93ZXItZG9tYWlucyA9IDwmcHdyYyBQV1JDX0dYQkJf
VlBVX0lEPjsKPiArCXBoeXMgPSA8JnN5c2N0cmw+Owo+ICAKPiAgCWFzc2lnbmVkLWNsb2NrcyA9
IDwmY2xrYyBDTEtJRF9IRE1JX1NFTD4sCj4gIAkJCSAgPCZjbGtjIENMS0lEX0hETUk+Owo+IEBA
IC0zMzYsNiArMzM3LDggQEAgJmhkbWlfdHggewo+ICB9Owo+ICAKPiAgJnN5c2N0cmwgewo+ICsJ
Y29tcGF0aWJsZSA9ICJhbWxvZ2ljLG1lc29uLWd4bC1oaGktc3lzY3RybCIsICJzaW1wbGUtbWZk
IiwgInN5c2NvbiI7Cj4gKwo+ICAJY2xrYzogY2xvY2stY29udHJvbGxlciB7Cj4gIAkJY29tcGF0
aWJsZSA9ICJhbWxvZ2ljLGd4bC1jbGtjIjsKPiAgCQkjY2xvY2stY2VsbHMgPSA8MT47CgpbU2V2
ZXJpdHk6IExvd10KVGhpcyBpc24ndCBhIGJ1ZywgYnV0IHRoZSBjb21taXQgdGl0bGUgYW5kIG1l
c3NhZ2UgZG8gbm90IG1hdGNoIHRoZSBjaGFuZ2UuClJhdGhlciB0aGFuIGFkZGluZyBhIGNoaWxk
IG5vZGUgdW5kZXIgJnN5c2N0cmwgd2l0aCBjb21wYXRpYmxlCiJhbWxvZ2ljLG1lc29uLWd4bC1o
ZG1pLXR4LXBoeSIsIHRoZSBwYXRjaCB1cGRhdGVzICZzeXNjdHJsIHRvIHVzZQoiYW1sb2dpYyxt
ZXNvbi1neGwtaGhpLXN5c2N0cmwiIGFuZCBwb2ludHMgJmhkbWlfdHgncyBwaHlzIHByb3BlcnR5
IGRpcmVjdGx5CmF0ICZzeXNjdHJsLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMS1tZXNvbi1kcm0tY3JlYXRlLWhkbWl0eC1w
aHktdjYtMC01Y2NkZjU3YTZjZjVAYWxpZWwuZnI/cGFydD0xMwoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QK
bGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

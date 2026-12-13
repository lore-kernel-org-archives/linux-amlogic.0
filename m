Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1240D606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dUvv4WdN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGprOLYp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Lqr78o+so4ctIjQ4M/ueQRXIi4tSkzFYWoYq3Nz60ag=; b=dUvv4WdNOMbYN889UsS9yGB0KZ
	ystristp6xMvIixSs/ZabzP82M0LsunZYUiWlL2OYB9u6NIOp8DJywY1mXZx0az+7nOSl28zdrHu8
	BPLIRF5WrE4/ootNQWNHId45EIEE1+bfIeCEzM4oQo/g11KGaYwiHdyLVKg1zh9DWgTq3UL4krsNq
	utSc/rhr96oi2GSHhXKERf7WeJDjVcuXtRb4olEClGBvXOC2eq+urKCZi+E/KwvHyuu+i/iHKclbp
	9t/VqyVcrNKpmLMweEXSjXX32hI6rqdGiL4AucZSwNTl/qg7Xy231nk2pxK+gfpArtx5ZeB1FjjgO
	sjT3ojeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchzG-00000004m2L-2gZB;
	Sun, 13 Dec 2026 11:43:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchzE-00000004m2A-2V96;
	Sun, 13 Dec 2026 11:43:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CC0D6010D;
	Sun, 13 Dec 2026 11:43:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1F0A1F01562;
	Sun, 13 Dec 2026 11:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162207;
	bh=43crA3tCfk/wQ6ln4tVZsPYSjpQbm9QC/A33DE2TDJo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LGprOLYpciCmsAPZe8g/3ntUxSUK57XjRYAy4B+8mSdyeN4mMObnoE+RU6acSFmtt
	 u7Pt+dTpHLuiEZuyK4pTDttCvRQOlt13ni8v7Z3vdf5Lmr2KdzEh9nYzeqH7tTvTmi
	 qLYOYxwnSXSfW61Us1nQ7Ef3M7CDt6+2CMAQSHg2PkdmectCPnozzlY8Ce60O/lLYi
	 kSN7qsV5c9k0qp8c4icM9FDf+maXO2eZ16Zea0eKY7EsQblYNdxjrTePjg4d+cwVvx
	 0HWOMZVvq8w9w6mDMKS/BtBZ55wVkpxZqxDiCoaGdrHsAqSxrmAUYiz9OWpDlrvq7m
	 ySL8Hppy3D3nA==
Message-ID: <sashiko-outbox-266736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-11-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-11-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:43:26 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogdDc6IHVuY2xhaW1lZCBDTEtJRF9TWVNfUENJRV9QSFkgZm9yCiAgdXNiM19wY2llX3Bo
eQotLQoKY29tbWl0IGI1ZjUyMzY4MzRmZmI2MmNjNTI2YTM3MTQ5NmY5Mjc5ZGVjYzQ5YmMKQXV0
aG9yOiBMdWNhcyBUYW51cmUgPHRhbnVyZUBsaW51eC5jb20+Cgphcm02NDogZHRzOiBhbWxvZ2lj
OiB0NzogYWRkIHRoZSBVU0IzIFBIWQoKVGhpcyBjb21taXQgYWRkcyB0aGUgdXNiM19wY2llX3Bo
eSBub2RlIHRvIHRoZSBBbWxvZ2ljIFQ3IGRldmljZXRyZWUgYW5kCndpcmVzIGl0IGludG8gdXNi
MCBhcyBpdHMgVVNCIDMgUEhZLgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9h
bWxvZ2ljL2FtbG9naWMtdDcuZHRzaSBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxv
Z2ljLXQ3LmR0c2kKPiBpbmRleCA1ZTgyZTczNmRiNWMzLi4zMmU0MWMxNGIzYWVlIDEwMDY0NAo+
IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXQ3LmR0c2kKPiArKysg
Yi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy10Ny5kdHNpCgpbIC4uLiBdCgo+
IEBAIC02NzIsNiArNjczLDIwIEBAIHVzYjJfcGh5MTogcGh5QDNlMDAwIHsKPiAgCQkJCSNwaHkt
Y2VsbHMgPSA8MD47Cj4gIAkJCX07Cj4gIAo+ICsJCQl1c2IzX3BjaWVfcGh5OiBwaHlANjIwMDAg
ewo+ICsJCQkJY29tcGF0aWJsZSA9ICJhbWxvZ2ljLHQ3LXVzYjMtcGNpZS1waHkiOwo+ICsJCQkJ
cmVnID0gPDB4MCAweDYyMDAwIDB4MCAweDIwMDA+LAo+ICsJCQkJICAgICAgPDB4MCAweDNhMDgw
IDB4MCAweDIwPjsKPiArCQkJCWNsb2NrcyA9IDwmcGNpZSBDTEtJRF9QQ0lFX1BMTD47Cj4gKwkJ
CQljbG9jay1uYW1lcyA9ICJyZWZfY2xrIjsKPiArCQkJCXJlc2V0cyA9IDwmcmVzZXQgUkVTRVRf
UENJRTFfUEhZPiwKPiArCQkJCQkgPCZyZXNldCBSRVNFVF9QQ0lFMV9BUEI+Owo+ICsJCQkJcmVz
ZXQtbmFtZXMgPSAicGh5IiwgImFwYiI7Cj4gKwkJCQlhc3NpZ25lZC1jbG9ja3MgPSA8JnBjaWUg
Q0xLSURfUENJRV9QTEw+Owo+ICsJCQkJYXNzaWduZWQtY2xvY2stcmF0ZXMgPSA8MTAwMDAwMDAw
PjsKPiArCQkJCSNwaHktY2VsbHMgPSA8MT47Cj4gKwkJCX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0K
RG9lcyB1c2IzX3BjaWVfcGh5IGFsc28gbmVlZCB0byBjbGFpbSBDTEtJRF9TWVNfUENJRV9QSFk/
CgpJbiBkcml2ZXJzL2Nsay9tZXNvbi90Ny1wZXJpcGhlcmFscy5jLCB0N19zeXNfcGNpZV9waHkg
aGFzIG5vCkNMS19JR05PUkVfVU5VU0VEIGZsYWcgKHVubGlrZSBnMTJhX3BjaWVfcGh5IG9uIEcx
MkEpLCBhbmQgbm8gbm9kZSBpbgphbWxvZ2ljLXQ3LmR0c2kgcmVmZXJlbmNlcyBDTEtJRF9TWVNf
UENJRV9QSFkuICBjbGtfZGlzYWJsZV91bnVzZWQoKQp3aWxsIHRoZXJlZm9yZSBkaXNhYmxlIHRo
aXMgZ2F0ZSBhdCBsYXRlX2luaXRjYWxsX3N5bmMuCgpJZiBDTEtJRF9TWVNfUENJRV9QSFkgZ2F0
ZXMgdGhlIEFQQiByZWdpc3RlciBidXMgb2YgcGh5QDYyMDAwIG9uIFQ3LApNTUlPIGFjY2Vzc2Vz
IGluIHBoeV9nMTJhX3VzYjNfaW5pdCgpIHdpbGwgZmFpbCB3aXRoIENSIGJ1cyB0aW1lb3V0cyBv
cgpidXMgYWJvcnRzIHdoZW4gcGh5LW1lc29uLWcxMmEtdXNiMy1wY2llIHByb2JlcyBhcyBhIG1v
ZHVsZSBhZnRlcgpsYXRlX2luaXRjYWxsX3N5bmMsIGJyZWFraW5nIFVTQiAzLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMzEx
MjUxMC45NjExNDEtMS10YW51cmVAbGludXguY29tP3BhcnQ9MTAKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0
CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

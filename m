Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FC0606A31D
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 06:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y8/slFF8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUU3V/BT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ycQ7cnCyq4I059j18FSrvHQBc19ABrLZxUTLfMpApj8=; b=y8/slFF8+db6FViaQLK7HIU/+U
	GTh1qeC/xp8iuN+S/sd/252soi/vR/Ycj5c81uR8SnX7pnCbUL0PL7BByOG6vnoO/EVadeJZhVboV
	7Qbvz3E3g8RUXWm9yZAUErchkvGydhH636a/xtD1HYfBen3BlTIdqnt4FuH5lgbYvrzb2Y0K6Y2lw
	ZqQAiib1rMgznfSmxeWmFje3HRgToIDjIJhoQ9L+aOg2DO9xslihoEd/dcVAGHF1pST672P34K4J2
	vTl4rddwMLItaHAFVwK9RqlWStgIVkgvSTmtG12yF7xO2ldShHNDK+wPzAABfyGFLgB7BPRVea1C9
	DXg3pktA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBNu-0000000AztU-1OPY;
	Wed, 09 Dec 2026 06:42:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBNr-0000000Azt5-0yh8
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 06:42:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B0D474034D;
	Wed,  9 Dec 2026 06:42:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A541F0092B;
	Wed,  9 Dec 2026 06:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798554;
	bh=yCmv3YubDvudtGtyBlxVgFmQYMPxfClckUnh/QnW5Ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EUU3V/BTfF341Msnh91KQTlQ7iXqxx4Rpvogx0/vMkNPJALEG/67/oHvyGYESZFum
	 6ohG9I+Ro0MTK/40KUPmyw5uBRh6Abk4Q7fnRNrnuieEK5Hs4J7xcjdgh/XFQ3GOyr
	 zeo8WgveciqUEWRHpp+5wcrsB+bLHtEEYkSIiVlONgtu8//YUUwaqHP/lhUe+kkp8M
	 +yBSOlLtE+/Uz40Ri6hM+aJgRJCHvk9FdnuaA0anvnO9GanPDvlMocGFvAX1jfIWI9
	 93RUJDAI3/PxRGYW1rxaq9qlKVLZzgthAV1wae+mRVpVzKEE5Pqx/K4zdjDnR4Vc6b
	 FzMWr5R0kAWvw==
Message-ID: <sashiko-outbox-258150@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/3] arm64: dts: amlogic: c3: Add tempsensor
 controller node
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261209-c3-thermal-v3-3-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
 <20261209-c3-thermal-v3-3-cbf64958257c@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:42:33 +0000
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
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBhcm02NDogZHRzOiBhbWxv
Z2ljOiBjMzogdGhlcm1hbCBub2RlIGxhY2tzIHRoZXJtYWwtem9uZXMgYW5kCiAgbGFiZWwKLSBb
TWVkaXVtXSBhcm02NDogZHRzOiBhbWxvZ2ljOiBjMzogdGhlcm1hbCBub2RlIGZhaWxzCiAgYW1s
b2dpYyx0aGVybWFsLnlhbWwgY2hlY2sKLSBbTWVkaXVtXSBhcm02NDogZHRzOiBhbWxvZ2ljOiBj
MzogdGhlcm1hbCBub2RlIG9taXRzIENMS0lEX1NZU19UU19QTEwKICBidXMgY2xvY2sKLS0KCmNv
bW1pdCAzMDkzMjdjN2Q5NmQ0NWI1ODU4MTFlYTQ5MmY0ZDgwNDk0ZTExZDRlCkF1dGhvcjogWGlh
bndlaSBaaGFvIDx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+Cgphcm02NDogZHRzOiBhbWxvZ2lj
OiBjMzogQWRkIHRlbXBzZW5zb3IgY29udHJvbGxlciBub2RlCgpUaGlzIGNvbW1pdCBhZGRzIHRo
ZSB0ZW1wZXJhdHVyZS1zZW5zb3JAMjAwMDAgbm9kZSBmb3IgdGhlIEFtbG9naWMgQzMKU29DIGZh
bWlseSBpbiBhbWxvZ2ljLWMzLmR0c2kuCgo+IGRpZmYgLS1naXQgYS9hcmNoL2FybTY0L2Jvb3Qv
ZHRzL2FtbG9naWMvYW1sb2dpYy1jMy5kdHNpIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2lj
L2FtbG9naWMtYzMuZHRzaQo+IGluZGV4IDRlNjc1N2E1N2ZiOWEuLjBhNTdkNDcxNmUzMWUgMTAw
NjQ0Cj4gLS0tIGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtYzMuZHRzaQo+
ICsrKyBiL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLWMzLmR0c2kKPiBAQCAt
NzU3LDYgKzc1NywxNyBAQCBjbGtjX3BsbDogY2xvY2stY29udHJvbGxlckA4MDAwIHsKPiAgCQkJ
CQkgICAgICAiZml4IjsKPiAgCQkJfTsKPiAgCj4gKwkJCXRlbXBlcmF0dXJlLXNlbnNvckAyMDAw
MCB7Cj4gKwkJCQljb21wYXRpYmxlID0gImFtbG9naWMsYzMtY3B1LXRoZXJtYWwiOwoKW1NldmVy
aXR5OiBIaWdoXQpXaWxsIGFtbG9naWNfdGhlcm1hbF9wcm9iZSgpIGFsd2F5cyBmYWlsIHdpdGgg
LUVOT0RFViBvbiBDMyBib2FyZHM/CgpUaGlzIG5vZGUgaXMgZW5hYmxlZCBieSBkZWZhdWx0LCBi
dXQgbmVpdGhlciBhbWxvZ2ljLWMzLmR0c2kgbm9yIGFueSBDMwpib2FyZCBEVFMgZGVmaW5lcyBh
IHRoZXJtYWwtem9uZXMgbm9kZS4gIGRldm1fdGhlcm1hbF9vZl96b25lX3JlZ2lzdGVyKCkKLT4g
b2ZfdGhlcm1hbF96b25lX2ZpbmQoKSByZXR1cm5zIC1FTk9ERVYgd2hlbiBubyB0aGVybWFsLXpv
bmVzIG5vZGUKZXhpc3RzLCBzbyBwcm9iZSBhYm9ydHMgYmVmb3JlIGVuYWJsaW5nIHRoZSBzZW5z
b3IuCgpUaGUgbm9kZSBhbHNvIGxhY2tzIGEgcGhhbmRsZSBsYWJlbCBmb3IgYSB0aGVybWFsLXpv
bmVzIGVudHJ5IHRvCnJlZmVyZW5jZSB2aWEgdGhlcm1hbC1zZW5zb3JzLiAgQWRkaW5nIGEgbGFi
ZWwgYW5kIGEgbWF0Y2hpbmcKdGhlcm1hbC16b25lcyBub2RlLCBvciBrZWVwaW5nIHRoZSBzZW5z
b3IgZGlzYWJsZWQgdW50aWwgYm9hcmRzIGRlZmluZQpvbmUsIHdvdWxkIGF2b2lkIHRoZSBwcm9i
ZSBmYWlsdXJlLgoKPiArCQkJCXJlZyA9IDwweDAgMHgyMDAwMCAweDAgMHg1MD47Cj4gKwkJCQlp
bnRlcnJ1cHRzID0gPEdJQ19TUEkgMzAgSVJRX1RZUEVfTEVWRUxfSElHSD47Cj4gKwkJCQljbG9j
a3MgPSA8JmNsa2NfcGVyaXBocyBDTEtJRF9UUz47CgpbU2V2ZXJpdHk6IE1lZGl1bV0KRG9lcyB0
aGlzIG5vZGUgYWxzbyBuZWVkIHRoZSBDTEtJRF9TWVNfVFNfUExMIGJ1cyBnYXRlIGNsb2NrPwoK
ZHJpdmVycy9jbGsvbWVzb24vYzMtcGVyaXBoZXJhbHMuYyByZWdpc3RlcnMgYzNfc3lzX3RzX3Bs
bCB3aXRoIGZsYWdzIDAKKFNZU19DTEtfRU4wX1JFRzAgYml0IDYpLCBhbmQgbm90aGluZyBpbiBh
bWxvZ2ljLWMzLmR0c2kgY2xhaW1zIGl0LgpJZiBpdCBnYXRlcyByZWdpc3RlciBhY2Nlc3MgbGlr
ZSB0aGUgY29ycmVzcG9uZGluZyBnYXRlIG9uIEExIGFuZCBUNywKY2xrX2Rpc2FibGVfdW51c2Vk
KCkgd2lsbCBkaXNhYmxlIGl0IGFuZCBicmVhayBsYXRlciBzZW5zb3IgYWNjZXNzZXMuCgpEb2N1
bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdGhlcm1hbC9hbWxvZ2ljLHRoZXJtYWwueWFt
bCBhbHNvCnJlc3RyaWN0cyB0d28tY2xvY2sgZGVzY3JpcHRpb25zIHRvIGFtbG9naWMsdDctdGhl
cm1hbCwgc28gaXQgd291bGQKbmVlZCB0byBhbGxvdyBidXMgYW5kIGNvcmUgY2xvY2tzIGZvciBh
bWxvZ2ljLGMzLWNwdS10aGVybWFsIGFzIHdlbGwKKGFtbG9naWNfdGhlcm1hbC5jIGFscmVhZHkg
dXNlcyBkZXZtX2Nsa19idWxrX2dldF9hbGwoKSkuCgo+ICsJCQkJYXNzaWduZWQtY2xvY2tzID0g
PCZjbGtjX3BlcmlwaHMgQ0xLSURfVFM+Owo+ICsJCQkJYXNzaWduZWQtY2xvY2stcmF0ZXMgPSA8
NTAwMDAwPjsKPiArCQkJCWFtbG9naWMsYW8tc2VjdXJlID0gPCZzZWNfYW8+OwoKW1NldmVyaXR5
OiBNZWRpdW1dCkRvZXMgZHRic19jaGVjayBmYWlsIG9uIHRoaXMgbm9kZSBhZ2FpbnN0IGFtbG9n
aWMsdGhlcm1hbC55YW1sPwoKQ29tbWl0ICJkdC1iaW5kaW5nczogdGhlcm1hbDogYW1sb2dpYzog
QWRkIGNvbXBhdGlibGUgc3RyaW5nIGZvciBDMyIKYWRkZWQgYW1sb2dpYyxjMy1jcHUtdGhlcm1h
bCB0byBjb21wYXRpYmxlLCBidXQgbm90IHRvIHRoZSBhbGxPZiBlbnVtCmFsb25nc2lkZSBhbWxv
Z2ljLGExLWNwdS10aGVybWFsIGFuZCBhbWxvZ2ljLGcxMmEtdGhlcm1hbC4KClNjaGVtYSB2YWxp
ZGF0aW9uIHRoZXJlZm9yZSB0YWtlcyB0aGUgZWxzZSBicmFuY2ggYW5kIHJlcXVpcmVzCmFtbG9n
aWMsc2VjdXJlLW1vbml0b3IgaW5zdGVhZCBvZiBhbWxvZ2ljLGFvLXNlY3VyZSwgZXZlbiB0aG91
Z2gKYW1sb2dpY190aGVybWFsX2MzX2NwdV9wYXJhbSB1c2VzIHN5c2Nvbi4gIEFkZGluZwphbWxv
Z2ljLGMzLWNwdS10aGVybWFsIHRvIHRoYXQgYWxsT2YgZW51bSB3b3VsZCBmaXggdGhlIG1pc21h
dGNoLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIwOS1jMy10aGVybWFsLXYzLTAtY2JmNjQ5NTgyNTdjQGFtbG9naWMuY29tP3Bh
cnQ9MwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dp
Ywo=

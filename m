Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133E1606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FpQis7UF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsgU9nFr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+mHtg1GdUHrwpzRrMX/b5LwzjOVzGJvwD4vtM0EF4JY=; b=FpQis7UFD8sjguSRoiIgLPnUpe
	GJGz7DTRXd1huLMuOaQxAwF3i+fGxC0Zw/Sb8Ih+y4F1fC2qOfj8x7pwtcIUx1r1LWsYebhcQd6jK
	VH74TDZdNCzy+2lS7qknPavszUUS8fcDm+ZeaihsKbNPceduzvmc/ReDwddBumCGc0i2vTR2U2oFP
	6lBwJTn/Myr5pwiTNUUh3gy4L+GBxvIymgBnB+mW7VUUQ2OUPDTfa8mQtGxQ1V5x18Bm6H+C9UpID
	E4Z2RzUMMgXx6U4rkm4t/PewoZCODnrfoBF8WJHf/JmmykrY+A1dLXNEWSbkFnvZOyh08YsQLV8kA
	T9KfKQzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvfl-000000001qd-3Fuh;
	Fri, 11 Dec 2026 08:08:09 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvfl-000000001qK-0gWl
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:08:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D99560E2B;
	Fri, 11 Dec 2026 08:08:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCC8E1F0093B;
	Fri, 11 Dec 2026 08:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796976488;
	bh=msVIgJ6UwMtAIW+DdOeXRt5idciBdHAKOaozd+AYatY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gsgU9nFrtrcSTLGqqFkqLeo/yFAjrttqLEQYECOkG9MJ/N/gbwyLzvuXbz1di1Wbv
	 AZ6yM1a5cRfQyTrjQRfYzvIXuSMJecXkJBXtwNtg3HVK1Vwq88LNawqQaRR/CjXgey
	 7FvIjYfFXEMaR04Vg9ShstWVkIykPFzPeAJEzY55U8RG2Wn76G1EHrQelHli8Js2jZ
	 RSNkUdgtGX0VE/gzMGRkO5OLGkdmGWRPXh/exefVVjsA2U9R7wdvxliqBkoST+aNKy
	 eGodFXKGLXKh1n1NGxNr+PWpID4QyrFlw0dhvYVAiShSUSndHqcyv8ImQ8AouuRv1I
	 9mb36LvlzYDkg==
Message-ID: <sashiko-outbox-262846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] arm64: dts: amlogic: s7: add the SCMI firmware
 node
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-1-3ec9796b557b@baylibre.com>
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
 <20261211-upstream-s7-clk-dt-v3-1-3ec9796b557b@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 08:08:07 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gYXJtNjQ6IGR0czogYW1sb2dp
Yzogczc6IHNyYW1ANTBmNjAwMCBvbWl0cyBuby1tZW1vcnktd2MgaW4KICBzZWNtb24gcmVnaW9u
Ci0tCgpjb21taXQgOTk2MGQxMmY0Y2U5NWU3MmQ2MWY2MDQxMjJkYWEyNDg5MTRkYjE2NQpBdXRo
b3I6IENhcmxvIENhaW9uZSA8Y2NhaW9uZUBiYXlsaWJyZS5jb20+Cgphcm02NDogZHRzOiBhbWxv
Z2ljOiBzNzogYWRkIHRoZSBTQ01JIGZpcm13YXJlIG5vZGUKClRoaXMgY29tbWl0IGFkZHMgdGhl
IFNDTUkgZmlybXdhcmUgbm9kZSwgaXRzIHNoYXJlZCBtZW1vcnkgU1JBTSBub2RlLCBhbmQKdGhl
IFNDTUkgY2xvY2sgSUQgaGVhZGVyIGZvciB0aGUgQW1sb2dpYyBTNyBTb0MgZmFtaWx5LgoKPiBk
aWZmIC0tZ2l0IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtczcuZHRzaSBi
L2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXM3LmR0c2kKPiBpbmRleCA2NDQ0
MGRmNGY1NDI2Li42OWRlYzMxMmU3ZDZlIDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtNjQvYm9vdC9k
dHMvYW1sb2dpYy9hbWxvZ2ljLXM3LmR0c2kKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2Ft
bG9naWMvYW1sb2dpYy1zNy5kdHNpCgpbIC4uLiBdCgo+IEBAIC0xMDksNiArMTEwLDM0IEBAIHh0
YWw6IHh0YWwtY2xrIHsKPiAgCQkjY2xvY2stY2VsbHMgPSA8MD47Cj4gIAl9Owo+ICAKPiArCXNy
YW1ANTBmNjAwMCB7Cj4gKwkJY29tcGF0aWJsZSA9ICJtbWlvLXNyYW0iOwo+ICsJCXJlZyA9IDww
eDAgMHgwNTBmNjAwMCAweDAgMHgxMDA+Owo+ICsJCSNhZGRyZXNzLWNlbGxzID0gPDE+Owo+ICsJ
CSNzaXplLWNlbGxzID0gPDE+Owo+ICsJCXJhbmdlcyA9IDwwIDB4MCAweDA1MGY2MDAwIDB4MTAw
PjsKPiArCj4gKwkJc2NtaV9zaG1lbTogc3JhbUAwIHsKPiArCQkJY29tcGF0aWJsZSA9ICJhcm0s
c2NtaS1zaG1lbSI7Cj4gKwkJCXJlZyA9IDwweDAgMHgxMDA+Owo+ICsJCX07Cj4gKwl9OwoKW1Nl
dmVyaXR5OiBMb3ddClNob3VsZCBzcmFtQDUwZjYwMDAgc2V0IG5vLW1lbW9yeS13Yz8gIFRoaXMg
cmVzdHMgb24gZmlybXdhcmUgYW5kIGFybTY0CmRldGFpbHMgbm90IGNvbmZpcm1lZCBmcm9tIHRo
ZSBrZXJuZWwgc291cmNlOiBkb2VzIFM3IEFURiByZXN0cmljdAphZGphY2VudCBtZW1vcnkgaW4g
dGhlIGVuY2xvc2luZyA0IEtpQiwgMTYgS2lCLCBvciA2NCBLaUIgcGFnZSBvZgpzZWNtb25ANTAw
MDAwMCB0byBTZWN1cmUgV29ybGQsIG9yIGlzIGEgbGl2ZSBQUk9UX05PUk1BTF9OQyBhbGlhcyB1
bnNhZmU/CgpXaXRob3V0IG5vLW1lbW9yeS13Yywgc3JhbV9wcm9iZSgpIG1hcHMgMHgwNTBmNjAw
MCB1c2luZwpkZXZtX2lvcmVtYXBfcmVzb3VyY2Vfd2MoKSAoUFJPVF9OT1JNQUxfTkMgb24gYXJt
NjQpLCByb3VuZGVkIHVwIHRvClBBR0VfU0laRSBpbnNpZGUgdGhlIG5vLW1hcCBzZWNtb25ANTAw
MDAwMCByZWdpb24uICBUaGF0IFBURSBzdGF5cyBsaXZlCndoaWxlIHNobWVtX3NldHVwX2lvbWFw
KCkgbWFwcyB0aGUgc2FtZSBwYWdlIGFzIFBST1RfREVWSUNFX25HblJFLgoKSWYgdGhlIGVuY2xv
c2luZyBwYWdlIGNvbnRhaW5zIFNlY3VyZS1Xb3JsZC1yZXN0cmljdGVkIG1lbW9yeSwgc3BlY3Vs
YXRpdmUKYWNjZXNzZXMgdGhyb3VnaCB0aGUgTm9ybWFsLU5DIG1hcHBpbmcgY2FuIHRyaWdnZXIg
U0Vycm9ycywgYXMgaW4KNjExOTJhOWQ4YTYzICgiYXJtNjQ6IHRlZ3JhOiBNYXJrIEJQTVAgY2hh
bm5lbHMgYXMgbm8tbWVtb3J5LXdjIikuICBBZGRpbmcKbm8tbWVtb3J5LXdjIHN3aXRjaGVzIHNy
YW1fcHJvYmUoKSB0byBQUk9UX0RFVklDRV9uR25SRS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDC
tyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTEtdXBzdHJlYW0tczctY2xr
LWR0LXYzLTAtM2VjOTc5NmI1NTdiQGJheWxpYnJlLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBs
aXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK

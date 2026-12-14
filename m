Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CD8606A31D
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 20:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YUlq7CLz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEUUl/wa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yeYUvRm1X8doNp2nEYGRyogx8CsOBDBLwR6Ury2cNa8=; b=YUlq7CLzQxzt88bzXdKVOImZk5
	by2sB+GLCNliEctoZc3aqQRD3iA1rKnqe/k6zyKllZtYOtcqkKbFwQHnU3UcFAZei0xMu3IqfqyhY
	Yng1uKWnb7VPSpAYs6iaZR260/MK3vLPSJ3uMKuysGkkXNYODGHzMWFfX+kSy9JKNGHT/ADqxob6C
	GwDUVziZCJwZPtZp3EyKNAA6ZbyMzOprZUjqo+dWtaGx9inYqMFyVkHBsagIafeFYP3o3Kcb4+NaC
	06HF2Y76H3fedMz5l6D/A7omSnnG0YpJyqXQzhFRAqApsr6T49l+xm5/3H19xMIMhdvp70F3cRWza
	BpzEqNmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCKS-00000008o4Q-3wVQ;
	Mon, 14 Dec 2026 20:07:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCKR-00000008o47-2uuB
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 20:07:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2FBD74461C;
	Mon, 14 Dec 2026 20:07:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C03951F00936;
	Mon, 14 Dec 2026 20:07:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797278843;
	bh=pD/RooVU3zyz1Zvh/76UoKfY4SfUy+DGpGUyo2Tfo3g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PEUUl/wan/KG4W2A9tHpt926lL5FQieOBlilUd6PdaW1kgjqp8GM8+Yd4Fpak4hHP
	 mSN+tFnjbMOEYmWXH4zRbVewvcNhBLiZqvk8iaTmyTbM27OQ8C6x962wyl0gHhNH0w
	 hIqyVhOxVTgm5qj8C5djgUAoVIHplAboeoSafoBywX6w+HNy2XYIw0+DZuYROk13nd
	 zcKwgzzoeXjCTKJ7V3m34Bd/cQbnZF+hbnMdibSsh4k+vDBn84v39i0MTHniJUOxqV
	 w8mW2fnERY3ck5swDW/mHyrWFDVvtBjeS3VhFRuFm75rNbP+iEqaqkNo6ejkr6MEDK
	 PT5+nFlpHvnlw==
Message-ID: <sashiko-outbox-269404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] pwm: meson: Add optional bus clock for S4 PWM
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-2-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
 <20261214-add-t7-sys-pwm-clk-v5-2-72108de3dd4e@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:07:22 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcHdtOiBtZXNvbjogYnJv
a2VuIGxvb3AgYm91bmQgYW5kIGNoYW5uZWwgaW5kZXhpbmcgd2hlbgogIHNraXBwaW5nIGJ1cyBj
bG9jawotLQoKY29tbWl0IDc2NWNkZjQ4NzNjNmYyNjE2NjExMTRiZmI4Y2E0N2MyYjZlMzJjNGIK
QXV0aG9yOiBSb25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCnB3bTog
bWVzb246IEFkZCBvcHRpb25hbCBidXMgY2xvY2sgZm9yIFM0IFBXTQoKVGhpcyBjb21taXQgcmV0
cmlldmVzIGFuZCBlbmFibGVzIGFuIG9wdGlvbmFsICJidXMiIGNsb2NrIGluCm1lc29uX3B3bV9p
bml0X2NoYW5uZWxzX3Blcl9jaGFubmVsX2NsaygpIGFuZCB1cGRhdGVzIHRoZSBjbG9jayBjb3Vu
dApjaGVjayBhbmQgY2hhbm5lbCBhc3NpZ25tZW50IGxvb3AgdG8gYWNjb3VudCBmb3IgaXQuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL3B3bS9wd20tbWVzb24uYyBiL2RyaXZlcnMvcHdtL3B3bS1t
ZXNvbi5jCj4gaW5kZXggM2EyOGM4NTMwODlmOC4uOWRkY2I2ZDU2YjQxNyAxMDA2NDQKPiAtLS0g
YS9kcml2ZXJzL3B3bS9wd20tbWVzb24uYwo+ICsrKyBiL2RyaXZlcnMvcHdtL3B3bS1tZXNvbi5j
Cj4gQEAgLTU1OSwyMCArNTU5LDI5IEBAIHN0YXRpYyBpbnQgbWVzb25fcHdtX2luaXRfY2hhbm5l
bHNfcGVyX2NoYW5uZWxfY2xrKHN0cnVjdCBwd21fY2hpcCAqY2hpcCkKPiAgCXN0cnVjdCBkZXZp
Y2UgKmRldiA9IHB3bWNoaXBfcGFyZW50KGNoaXApOwo+ICAJc3RydWN0IG1lc29uX3B3bSAqbWVz
b24gPSB0b19tZXNvbl9wd20oY2hpcCk7Cj4gIAlzdHJ1Y3QgY2xrX2J1bGtfZGF0YSAqY2xrczsK
PiArCXN0cnVjdCBjbGsgKmJ1c19jbGs7Cj4gIAl1bnNpZ25lZCBpbnQgaTsKPiAgCWludCBudW07
Cj4gIAo+ICsJYnVzX2NsayA9IGRldm1fY2xrX2dldF9vcHRpb25hbF9lbmFibGVkKGRldiwgImJ1
cyIpOwo+ICsJaWYgKElTX0VSUihidXNfY2xrKSkKPiArCQlyZXR1cm4gZGV2X2Vycl9wcm9iZShk
ZXYsIFBUUl9FUlIoYnVzX2NsayksICJGYWlsZWQgdG8gZ2V0IGJ1cyBjbG9ja1xuIik7Cj4gKwo+
ICAJbnVtID0gZGV2bV9jbGtfYnVsa19nZXRfYWxsKGRldiwgJmNsa3MpOwo+ICAJaWYgKG51bSA8
IDApCj4gIAkJcmV0dXJuIGRldl9lcnJfcHJvYmUoZGV2LCBudW0sICJGYWlsZWQgdG8gZ2V0IGNs
b2Nrc1xuIik7Cj4gIAo+IC0JaWYgKG51bSAhPSBjaGlwLT5ucHdtKQo+ICsJaWYgKG51bSAhPSBj
aGlwLT5ucHdtICsgKGJ1c19jbGsgPyAxIDogMCkpCj4gIAkJcmV0dXJuIGRldl9lcnJfcHJvYmUo
ZGV2LCAtRUlOVkFMLAo+ICAJCQkJICAgICAiZXhwZWN0ZWQgJXUgY2xvY2tzLCBnb3QgJWRcbiIs
Cj4gLQkJCQkgICAgIGNoaXAtPm5wd20sIG51bSk7Cj4gKwkJCQkgICAgIGNoaXAtPm5wd20gKyAo
YnVzX2NsayA/IDEgOiAwKSwgbnVtKTsKPiArCj4gKwlmb3IgKGkgPSAwOyBpIDwgY2hpcC0+bnB3
bTsgaSsrKSB7Cj4gKwkJaWYgKGNsa3NbaV0uaWQgJiYgIXN0cmNtcChjbGtzW2ldLmlkLCAiYnVz
IikpCj4gKwkJCWNvbnRpbnVlOwo+ICAKPiAtCWZvciAoaSA9IDA7IGkgPCBjaGlwLT5ucHdtOyBp
KyspCj4gIAkJbWVzb24tPmNoYW5uZWxzW2ldLmNsayA9IGNsa3NbaV0uY2xrOwo+ICsJfQoKW1Nl
dmVyaXR5OiBNZWRpdW1dCkNhbiB0aGlzIGxvb3AgbGVhdmUgYSBtZXNvbi0+Y2hhbm5lbHNbXS5j
bGsgZW50cnkgTlVMTCBhbmQgbWlzYXNzaWduIHRoZQpvdGhlciBjaGFubmVsIGNsb2NrcyB3aGVu
ICJidXMiIGlzIG5vdCB0aGUgbGFzdCBjbG9jayBpbiB0aGUgZGV2aWNlIHRyZWU/CgpXaGVuICJi
dXMiIGFwcGVhcnMgYmVmb3JlIGluZGV4IGNoaXAtPm5wd20sIGNvbnRpbnVlIHNraXBzIGFzc2ln
bmluZwptZXNvbi0+Y2hhbm5lbHNbaV0uY2xrLCBzaGlmdHMgbGF0ZXIgY2xvY2tzIG9udG8gdGhl
IHdyb25nIGNoYW5uZWwsIGFuZApkcm9wcyBjbGtzW2NoaXAtPm5wd21dLiAgUHJvYmUgc3RpbGwg
c3VjY2VlZHMsIGFuZCB3YXZlZm9ybSByZXF1ZXN0cyBvbgp0aGUgTlVMTCBjaGFubmVsIHRoZW4g
ZmFpbCB3aXRoIC1FSU5WQUwgaW4gbWVzb25fcHdtX3JvdW5kX3dhdmVmb3JtX3RvaHcoKS4KCldo
ZW4gImJ1cyIgaXMgbGlzdGVkIGxhc3QgYXQgaW5kZXggY2hpcC0+bnB3bSwgdGhlIHN0cmNtcCgp
IGNoZWNrIGlzCnVucmVhY2hhYmxlLiAgQ2FsbGluZyBib3RoIGRldm1fY2xrX2dldF9vcHRpb25h
bF9lbmFibGVkKCkgYW5kCmRldm1fY2xrX2J1bGtfZ2V0X2FsbCgpIGFsc28gYWNxdWlyZXMgdGhl
ICJidXMiIGNsb2NrIHR3aWNlLgoKSXRlcmF0aW5nIGkgdXAgdG8gbnVtIHdpdGggYSBzZXBhcmF0
ZSBjaGFubmVsIGluZGV4LCBhbmQgZW5hYmxpbmcgdGhlCiJidXMiIGNsb2NrIGZyb20gY2xrc1td
IGluc3RlYWQgb2YgZmV0Y2hpbmcgaXQgdHdpY2UsIHdvdWxkIGF2b2lkIHRoZXNlCmlzc3Vlcy4K
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMTQtYWRkLXQ3LXN5cy1wd20tY2xrLXY1LTAtNzIxMDhkZTNkZDRlQGFsaWVsLmZyP3Bh
cnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGlu
dXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3Jn
Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dp
Ywo=

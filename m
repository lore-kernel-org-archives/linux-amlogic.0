Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D5606A32A
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=41PMZSLF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCr6y9lV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2tlri6Mq/32h9vel9fLcLZWQV1M68fpRWUzkEFH9pCo=; b=41PMZSLFK0XhRFDkRMPHh8LZSW
	ZMjdDSMRx4DNVBlEl0inSP4IILgY7R3Ix7gwVJC3UpbbiZIbdMGdI7L8SVXAx4n2X2hM/6nFYClcV
	/9xLw4RYM7QngMVqjG5NVxau6lJF91mB32DWeilhNI8h8fu+xQ1NcdrLT9ZNBk7Pq3P+Z4Sb0Ix5L
	xoZv/WflSPW4K+V267vmc1UBZIcoE0vSZo1pHXKZ9sKUjK8wx5OKStulJDdMjOj0WvB2B6HHKsNY8
	ATkK/xlLlRH+5dpvIcEVAZTdzMCV2xJ5eEaUujZaHpEM+xi18ye5qXEN+Sw/4QgrqLp1Kx54vM+qk
	ppJK+jzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOcH-0000000DHjO-2r5b;
	Wed, 09 Dec 2026 20:50:21 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbOcG-0000000DHjI-1Btt
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 20:50:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0501540C25;
	Wed,  9 Dec 2026 20:50:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6DF91F00A07;
	Wed,  9 Dec 2026 20:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849419;
	bh=QcjKLubVaznqcfKullK8v05yt3iReg5/3YgtqwvYd7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SCr6y9lV1GNTu3UGlIdKlHTRKjbcNOyRXESMQK5AtN170JqUIkScDhdLiUkfqSnos
	 bibAObXshN0vz59J+4iWFVVZhyBWwn8BlEzS0cv2p0NKUF0ZKMjCh70XoSgOEfmzNW
	 nYYwVCvB5ZErwsrzHxDFcO6ptD3NTWKN9kkydZwuD7ObbuXfm2yRCYDOvRhgIoHCMK
	 Qg/cb5AeqwTkZwfIX8voF62fe7z/CgWOh2+OS6ZQdwROsjJeRy1XCJrWly/w65fiLZ
	 BEdp1kzTkJqhc7gTiOxNA6I9iiYOvl60yNyCXRHN2aH5LDtX42tvIgB8fui0bZQpfj
	 Smf3nBv8os3tQ==
Message-ID: <sashiko-outbox-259667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/meson: encoder_dsi: assign priv before
 drm_bridge_add()
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org
Cc: neil.armstrong@linaro.org
In-Reply-To: <00E1E4CD-DCDD-4193-B9EB-6EB3231FA5F1@stu.pku.edu.cn>
References: <00E1E4CD-DCDD-4193-B9EB-6EB3231FA5F1@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:50:19 +0000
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21lc29uOiBpbmFwcHJv
cHJpYXRlIENjOiBzdGFibGUgdGFnIGZvciB1bnJlYWNoYWJsZSBwcm9iZQogIHJhY2UKLS0KCmNv
bW1pdCBmOWMwZGE2ZmNkMDJiMDhkMmQzY2E2ZWZkYzZiYzExYjE3ZjUzMjMyCkF1dGhvcjogWXVh
bmZ1IFhpZSA8eXVhbmZ1eGllQHN0dS5wa3UuZWR1LmNuPgoKPiBkcm0vbWVzb246IGVuY29kZXJf
ZHNpOiBhc3NpZ24gcHJpdiBiZWZvcmUgZHJtX2JyaWRnZV9hZGQoKQo+Cj4gbWVzb25fZW5jb2Rl
cl9kc2lfcHJvYmUoKSBwdWJsaXNoZXMgdGhlIERTSSBicmlkZ2UgYmVmb3JlIHN0b3JpbmcgdGhl
Cj4gZHJpdmVyIHByaXZhdGUgZGF0YTogZHJtX2JyaWRnZV9hZGQoKSBydW5zIGF0Cj4gZHJpdmVy
cy9ncHUvZHJtL21lc29uL21lc29uX2VuY29kZXJfZHNpLmM6MTM1IGFuZCB0aGUgYXNzaWdubWVu
dAo+ICJtZXNvbl9lbmNvZGVyX2RzaS0+cHJpdiA9IHByaXYiIGZvbGxvd3MgYXQgOjEzNy4gIFRo
ZSBicmlkZ2UgY29tZXMKPiBmcm9tIGRldm1fZHJtX2JyaWRnZV9hbGxvYygpLCB3aGljaCB6ZXJv
LWluaXRpYWxpemVzIHRoZSB3aG9sZQo+IGNvbnRhaW5lciwgc28gLT5wcml2IGlzIE5VTEwgdW50
aWwgdGhlIGFzc2lnbm1lbnQuCj4KPiBkcm1fYnJpZGdlX2FkZCgpIGxpbmtzIHRoZSBicmlkZ2Ug
aW50byB0aGUgZ2xvYmFsIGJyaWRnZV9saXN0IGFuZAo+IHJlbGVhc2VzIGJyaWRnZV9sb2NrIGJl
Zm9yZSBpdCByZXR1cm5zLCBzbyBmcm9tIHRoYXQgcG9pbnQgYSBjb25jdXJyZW50Cj4gb2ZfZHJt
X2ZpbmRfYW5kX2dldF9icmlkZ2UoKSBjYW4gb2J0YWluIHRoZSBicmlkZ2UgYW5kIGNhbGwgaXRz
IG9wcy4KPiBtZXNvbl9lbmNvZGVyX2RzaV9hdG9taWNfZGlzYWJsZSgpIGxvYWRzIC0+cHJpdiBh
bmQgdGhlbiB3cml0ZXMKPiBwcml2LT5pb19iYXNlICsgX1JFRyhFTkNMX1ZJREVPX0VOKSB3aXRo
IG5vIGNoZWNrIGluIGJldHdlZW47IGFuCj4gYXRvbWljX2Rpc2FibGUoKSB0aGF0IHJ1bnMgd2hp
bGUgLT5wcml2IGlzIHN0aWxsIE5VTEwgcmVhZHMKPiBOVUxMICsgMTYgKG9mZnNldG9mKHN0cnVj
dCBtZXNvbl9kcm0sIGlvX2Jhc2UpKSBhbmQgdGhlIGNhbGxpbmcgdGFzawo+IGRpZXMgaW4gdGhl
IG9vcHMuCj4KPiBBIHY3LjMgS0FTQU4ga2VybmVsIHdpdGggdGhlIHVubW9kaWZpZWQgZHJpdmVy
LCB3aXRoIGEgdGVzdCBtb2R1bGUKPiBsb29raW5nIHRoZSBicmlkZ2UgdXAgZnJvbSBhbm90aGVy
IENQVSBhbmQgY2FsbGluZyBhdG9taWNfZGlzYWJsZSgpCj4gaW5zaWRlIHRoZSB3aW5kb3cgaGVs
ZCBvcGVuIGJ5IGEga3JldHByb2JlIGZvciAxMDAwIG1zOgo+Cj4gIEJVRzogS0FTQU46IG51bGwt
cHRyLWRlcmVmIGluIG1lc29uX2VuY29kZXJfZHNpX2F0b21pY19kaXNhYmxlKzB4MjkvMHg1MCBb
bWVzb25fZHJtXQo+ICBSZWFkIG9mIHNpemUgOCBhdCBhZGRyIDAwMDAwMDAwMDAwMDAwMTAgYnkg
dGFzayByZXByby84MAo+ICBDUFU6IDEgVUlEOiAwIFBJRDogODAgQ29tbTogcmVwcm8gVGFpbnRl
ZDogRyAgICAgICAgICAgTyAgICAgICAgNy4zLjAgIzEgUFJFRU1QVChsYXp5KQo+ICBDYWxsIFRy
YWNlOgo+ICAgPFRBU0s+Cj4gICBtZXNvbl9lbmNvZGVyX2RzaV9hdG9taWNfZGlzYWJsZSsweDI5
LzB4NTAgW21lc29uX2RybV0KPiAgIGI4NV9raWNrZXJfdGhyZWFkKzB4ZmEvMHgxMzAgW2I4NV9r
aWNrXQo+ICAga3RocmVhZCsweDFkYy8weDIyMAo+ICAgcmV0X2Zyb21fZm9yaysweDNjYS8weDUz
MAo+ICAgcmV0X2Zyb21fZm9ya19hc20rMHgxYS8weDMwCj4gICA8L1RBU0s+Cj4gIEJVRzoga2Vy
bmVsIE5VTEwgcG9pbnRlciBkZXJlZmVyZW5jZSwgYWRkcmVzczogMDAwMDAwMDAwMDAwMDAxMAo+
ICBPb3BzOiBPb3BzOiAwMDAwIFsjMV0gU01QIEtBU0FOIE5PUFRJCj4KPiBObyBpbi10cmVlIGNh
bGxlciByZWFjaGVzIHRoaXMgYnJpZGdlIGluc2lkZSB0aGUgd2luZG93OiB0aGUKPiBhdG9taWNf
KiBjYWxsYmFja3Mgb25seSBiZWNvbWUgcmVhY2hhYmxlIHRocm91Z2ggZHJtX2Rldl9yZWdpc3Rl
cigpLAo+IHdoaWNoIHJ1bnMgbGF0ZXIgaW4gdGhlIHNhbWUgcHJvYmUuICBUaGUgd2luZG93IGl0
c2VsZiBpcyB0d28KPiBzdGF0ZW1lbnRzIG9mIHByb2JlIHRpbWU7IHRoZSByZXBvcnQgYWJvdmUg
d2FzIHByb2R1Y2VkIGJ5IGFuCj4gb3V0LW9mLXRyZWUsIHJvb3QtbG9hZGFibGUgdGVzdCBtb2R1
bGUgdGhhdCBsb29rcyB0aGUgYnJpZGdlIHVwIGFuZAo+IGNhbGxzIGF0b21pY19kaXNhYmxlKCkg
ZGlyZWN0bHksIHdpdGggYSBrcmV0cHJvYmUgd2lkZW5pbmcgdGhlIHdpbmRvdwo+IGZvciB0ZXN0
aW5nLgo+Cj4gQXNzaWduIC0+cHJpdiBiZWZvcmUgZHJtX2JyaWRnZV9hZGQoKSBzbyB0aGF0IHRo
ZSBicmlkZ2UgaXMgb25seQo+IHB1Ymxpc2hlZCBvbmNlIGl0cyBwcml2YXRlIHBvaW50ZXIgaXMg
c2V0Lgo+Cj4gRml4ZXM6IDQyZGNmMTVmOTAxYyAoImRybS9tZXNvbjogYWRkIERTSSBlbmNvZGVy
IikKPiBDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwo+IFNpZ25lZC1vZmYtYnk6IFl1YW5mdSBY
aWUgPHl1YW5mdXhpZUBzdHUucGt1LmVkdS5jbj4KCltTZXZlcml0eTogTG93XQpTaG91bGQgQ2M6
IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcgYmUgZHJvcHBlZCBmcm9tIHRoaXMgY29tbWl0PwoKQXMg
dGhlIGNvbW1pdCBtZXNzYWdlIG5vdGVzLCBubyBpbi10cmVlIGNhbGxlciByZWFjaGVzIHRoaXMg
YnJpZGdlIGJlZm9yZQpkcm1fZGV2X3JlZ2lzdGVyKCkgcnVucyBsYXRlciBpbiBtZXNvbl9kcnZf
YmluZF9tYXN0ZXIoKSwgYW5kIHJlcHJvZHVjaW5nIHRoZQp3aW5kb3cgcmVxdWlyZXMgYW4gb3V0
LW9mLXRyZWUgbW9kdWxlLgoKRG9jdW1lbnRhdGlvbi9wcm9jZXNzL3N0YWJsZS1rZXJuZWwtcnVs
ZXMucnN0IHJlc3RyaWN0cyBzdGFibGUgYmFja3BvcnRzIHRvCnJlYWwgYnVncyB0aGF0IGFmZmVj
dCB1c2VycyBhbmQgZXhjbHVkZXMgdGhlb3JldGljYWwgcmFjZSBjb25kaXRpb25zIHdpdGhvdXQK
YW4gZXhwbG9pdGF0aW9uIHBhdGguCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9z
YXNoaWtvLmRldi8jL3BhdGNoc2V0LzAwRTFFNENELURDREQtNDE5My1COUVCLTZFQjMyMzFGQTVG
MUBzdHUucGt1LmVkdS5jbj9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWFtbG9naWMK

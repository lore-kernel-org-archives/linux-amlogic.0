Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50240606A32C
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 09:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IZL0HXVw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a846PMOH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R6LrrOgVjOBm4dYXMWqP2Nr7MMrEKv/5LtIhfmT2OSM=; b=IZL0HXVwdb3VicvLdabyZszkLW
	pZHsZ00kA/YKDahHDnSQBQUVobGqy/SNVyePcN5iAcZx2LBx3F1sviLR9HkP/NVJ6QLQK2eLae+YU
	0dW/ARsAdfVEK06b5zw2nUkXd6c9Jb6xO1Do5eCDPfxXZF+oHobD2SOGZXn4OQVqynPugbGxeF046
	7sDepGF+PorVNTPkPyQsj7iV9spxUbFvVbeUnF9SCCQUVTT/v/mhnPik+uGpeTd9u9twQelW559At
	WqSofvG/X5z5xeD1ZtspL5D89nRd5Ukk0N71gEHhggi+yKEOtOgGNfzjOnn0B5MtaUl0fGl9JOwWN
	jDctOwFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8FO-0000000GKu7-4Ais;
	Thu, 17 Dec 2026 09:58:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe8FN-0000000GKss-0Ucu
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 09:58:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C8BAE45C8F;
	Thu, 17 Dec 2026 09:58:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E0951F01566;
	Thu, 17 Dec 2026 09:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501480;
	bh=8m1O2Q06Nh2zhWFzao9D3JpM2KhvIUvc0bxX1f2OVz0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a846PMOHW6iOg6Sd2HNOgI0nAAOIEiPF4t7EeGIOOjZDhtblr+dsXawW1ou/lDDgQ
	 a+/MPYtef84Puv5UhTExz+L87yUK/CTIObUQLt94ioCoAFsTb2AvMLOhMVAo4aQePq
	 Hn6DIplMYdV+Sb3+Y+LRMp0XnYeltp29jQsKTZ2tqE3urBsiplKfjBBd5RbBCSXJS8
	 J6OMWMjncmKEjvih4x48XHqWxTOtYW8Y1pUYHluWCuUpLkx5GUlQdiGhWe6lgXw5NZ
	 2xAeXUQIE7HT/RqHM0lDL9AvVayeLjU7IckBf4VBQMgEBhaR6Ts1jm7EPGChbFwC0k
	 sxz5BOjpjwBDw==
Message-ID: <sashiko-outbox-274946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 2/2] drm/ci: uprev mesa
To: "Vignesh Raman" <vignesh.raman@collabora.com>, dri-devel@lists.freedesktop.org
Cc: linux-amlogic@lists.infradead.org, amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, virtualization@lists.linux.dev, neil.armstrong@linaro.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261217094916.3260449-3-vignesh.raman@collabora.com>
References: <20261217094916.3260449-1-vignesh.raman@collabora.com>
 <20261217094916.3260449-3-vignesh.raman@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:57:59 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL2NpOiBkcm1fdmlydGdw
dSB0ZXN0cyBsaXN0ZWQgaW4gdmttcy1ub25lLWZhaWxzLnR4dCBpbnN0ZWFkCiAgb2Ygc2tpcHBl
ZAotLQoKY29tbWl0IGY4MTI5ZDE3ZTVmNGNhMmVmYWI2YzRjZTZkMDIzYjhmMjk1ZmZlYjgKQXV0
aG9yOiBWaWduZXNoIFJhbWFuIDx2aWduZXNoLnJhbWFuQGNvbGxhYm9yYS5jb20+Cgpkcm0vY2k6
IHVwcmV2IG1lc2EKClRoaXMgY29tbWl0IHVwZGF0ZXMgdGhlIE1lc2EgQ0kgcmV2aXNpb24gYW5k
IGNvbnRhaW5lciB0YWdzLCBhZGp1c3RzCmRpc2FibGVkIENJIGpvYnMsIGFuZCByZWZyZXNoZXMg
dGhlIERSTSBDSSBleHBlY3RhdGlvbiBmaWxlcy4KClsgLi4uIF0KCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvZ3B1L2RybS9jaS94ZmFpbHMvdmttcy1ub25lLWZhaWxzLnR4dCBiL2RyaXZlcnMvZ3B1
L2RybS9jaS94ZmFpbHMvdmttcy1ub25lLWZhaWxzLnR4dAo+IGluZGV4IDAyOWJkNDk1NmU4NTku
LmE1ZWQ5NjNkYTI4MTIgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2NpL3hmYWlscy92
a21zLW5vbmUtZmFpbHMudHh0Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2NpL3hmYWlscy92a21z
LW5vbmUtZmFpbHMudHh0Cj4gQEAgLTEsMyArMSw3IEBACj4gK2RybV92aXJ0Z3B1QGRybS12aXJ0
Z3B1LTNkLXRyYW5zZmVyLWZyb20taG9zdCxGYWlsCj4gK2RybV92aXJ0Z3B1QGRybS12aXJ0Z3B1
LWNvbnRleHQtaW5pdCxGYWlsCj4gK2RybV92aXJ0Z3B1QGRybS12aXJ0Z3B1LWV4ZWNidWZmZXIs
RmFpbAo+ICtkcm1fdmlydGdwdUBkcm0tdmlydGdwdS1nZXQtY2FwcyxGYWlsCj4gIGttc19jdXJz
b3JfY3JjQGN1cnNvci1yYXBpZC1tb3ZlbWVudC0yNTZ4ODUsRmFpbAo+ICBrbXNfY3Vyc29yX2Ny
Y0BjdXJzb3ItcmFwaWQtbW92ZW1lbnQtMzJ4MTAsRmFpbAo+ICBrbXNfY3Vyc29yX2NyY0BjdXJz
b3ItcmFwaWQtbW92ZW1lbnQtNjR4NjQsRmFpbAoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGVz
ZSBkcm1fdmlydGdwdSB0ZXN0cyBiZSBza2lwcGVkIHZpYSBeZHJtX3ZpcnRncHUuKiBpbgp2a21z
LW5vbmUtc2tpcHMudHh0IGluc3RlYWQgb2YgdHJhY2tlZCBhcyBleHBlY3RlZCBmYWlsdXJlcyBo
ZXJlPwoKdmttcy1ub25lLXNraXBzLnR4dCBhbHJlYWR5IHNraXBzIG90aGVyIGRyaXZlci1zcGVj
aWZpYyBJR1Qgc3VpdGVzIGZvciB0aGUKdmttczpub25lIGpvYi4gIExpc3RpbmcgZHJtX3ZpcnRn
cHUgaW4gdmttcy1ub25lLWZhaWxzLnR4dCBrZWVwcyBydW5uaW5nCnZpcnRpb19ncHUgdGVzdHMg
b24gdmttcyBhbmQgd2lsbCBjYXVzZSB2a21zOm5vbmUgdG8gZmFpbCBpZiBjcm9zdm0gb3IgSUdU
CmJlaGF2aW9yIGNoYW5nZXMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNo
aWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjE3MDk0OTE2LjMyNjA0NDktMS12aWduZXNoLnJhbWFu
QGNvbGxhYm9yYS5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1hbWxvZ2ljCg==

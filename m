Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01391606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 17:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=srQASpDO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQitF5+H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4iwQZMyVw0LvQUOs3bS+KgY6Edr+LK73aG7xtdA2wNo=; b=srQASpDO+l4ZZiIQbP0EE87bbr
	cTHW1Zrn4C7vkfekssYSjObKJdBzVcYJ+tudFn9N0l8sPFd1/jsBfM0NddWF6HcvMkcgUl/1uPeQO
	dB6hGTRVgFlsN+4zA13cmE/2PZVENDvVAJHVASDuLNampnjgZDh8f9Y7PbUxJz3WeKeZ26EIgZUEx
	KyQASN2vbVefNrkjqu4i2uq8Wdbhr0wSavsXwZ5dajPxbtDhVOMqvilJDgHAtO3n2Yyz2xa4EpRPa
	ujWwAAD2F4mJI1q+iWOJmyMVydSi+yiGJUB2OQimEWjCFOLO5xrn/fypi7/zxDnf/y6cKji+NMNiz
	d476eJag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcn3t-00000005Pbd-2Lvx;
	Sun, 13 Dec 2026 17:08:37 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcn3r-00000005PbH-3XNo
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 17:08:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 52BC841600;
	Sun, 13 Dec 2026 17:08:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9CA81F0156B;
	Sun, 13 Dec 2026 17:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181715;
	bh=0H1werJWEEVz06ARcItHv/ZsD9HSRmaExRdLVRyVSF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CQitF5+Hr5tAWwj0F8cGf5RS096qtEgpGWKl96L/HyA2uffRZm9uK2cLFpjHq1Cb2
	 MyESlldddJoXgkoJTFRu9DvmW1OXkcyzchRSxPI4TNz1Y3QNNHOHgnnOC/dVbaXsyH
	 RXk5uH1fx8byx3mZK98j7Eb5NKWBpPVYVSybE5Ny/W7kenEgVAtSmAUsD8iUUXx+46
	 42/0YmlQcIP82aq8rvOI9VAmrHEg/AGduz2FLgT//8SBHmXR/QQeEewbiK6shNaYqb
	 vGcBlHddXGA9Q9HjLA5T3CFKJiIuQaNsLLvKEKjbF208/dxBW1PxVgiC6GLrBgnrRp
	 H2Q9H/VI30iQA==
Message-ID: <sashiko-outbox-267039@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] dmaengine: amlogic: Destroy free_wq after devres
 DMA device unregistration
To: "Lee Jones" <lee@kernel.org>, linux-amlogic@lists.infradead.org, dmaengine@vger.kernel.org
Cc: vkoul@kernel.org, Frank.Li@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261213165545.3432049-5-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-5-lee@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 17:08:33 +0000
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZG1hZW5naW5lOiBhbWxvZ2lj
OiBjb21taXQgbWVzc2FnZSBtaXNzdGF0ZXMKICBkbWFfYXN5bmNfZGV2aWNlX3VucmVnaXN0ZXIo
KQotLQoKY29tbWl0IDYwMDliZDcwNGVkMzg5YTJhMTY4ZmMwMWJiMmQ2YzBmMGU2ODZhMWUKQXV0
aG9yOiBMZWUgSm9uZXMgPGxlZUBrZXJuZWwub3JnPgoKZG1hZW5naW5lOiBhbWxvZ2ljOiBEZXN0
cm95IGZyZWVfd3EgYWZ0ZXIgZGV2cmVzIERNQSBkZXZpY2UgdW5yZWdpc3RyYXRpb24KClRoaXMg
Y29tbWl0IHN3aXRjaGVzIGFtbF9kbWEtPmZyZWVfd3EgZnJvbSBhbGxvY19vcmRlcmVkX3dvcmtx
dWV1ZSgpIHRvCmRldm1fYWxsb2Nfb3JkZXJlZF93b3JrcXVldWUoKSBpbiBhbWxfZG1hX3Byb2Jl
KCkgYW5kIGRyb3BzIHRoZSBleHBsaWNpdApkZXN0cm95X3dvcmtxdWV1ZSgpIGNhbGwgZnJvbSBh
bWxfZG1hX3JlbW92ZSgpLgoKPiBhbWxfZG1hX3Byb2JlKCkgcmVnaXN0ZXJzIHRoZSBETUEgZGV2
aWNlIHdpdGgKPiBkbWFlbmdpbmVtX2FzeW5jX2RldmljZV9yZWdpc3RlcigpLCBzbyBkbWFfYXN5
bmNfZGV2aWNlX3VucmVnaXN0ZXIoKSBpcwo+IGRlZmVycmVkIHVudGlsIGRldnJlcyByZWxlYXNl
IGFmdGVyIGFtbF9kbWFfcmVtb3ZlKCkgcmV0dXJucy4gIEhvd2V2ZXIsCj4gYW1sX2RtYV9yZW1v
dmUoKSBkZXN0cm95cyBhbWxfZG1hLT5mcmVlX3dxIGRpcmVjdGx5LCBjYXVzaW5nCj4gYW1sX2Rt
YV9mcmVlX2Rlc2MoKSB0byBxdWV1ZSB3b3JrIG9udG8gYSBkZXN0cm95ZWQgd29ya3F1ZXVlIHdo
ZW4KPiBjaGFubmVscyBhbmQgZGVzY3JpcHRvcnMgYXJlIHJlbGVhc2VkIGR1cmluZyBkZXZyZXMg
dGVhcmRvd24sIGFuZCBlYXJseQo+IGVycm9yIHJldHVybnMgaW4gYW1sX2RtYV9wcm9iZSgpIGFs
c28gbGVhayBhbWxfZG1hLT5mcmVlX3dxLgoKW1NldmVyaXR5OiBMb3ddCklzIHRoZSBjb21taXQg
bWVzc2FnZSBhY2N1cmF0ZSBhYm91dCBkbWFfYXN5bmNfZGV2aWNlX3VucmVnaXN0ZXIoKQp0cmln
Z2VyaW5nIGFtbF9kbWFfZnJlZV9kZXNjKCkgZHVyaW5nIGRldnJlcyB0ZWFyZG93bj8KCmRtYV9h
c3luY19kZXZpY2VfdW5yZWdpc3RlcigpIHVucmVnaXN0ZXJzIHRoZSBjaGFubmVscyBhbmQgZHJv
cHMgdGhlIERNQQpkZXZpY2UgcmVmZXJlbmNlLCBidXQgaXQgbmV2ZXIgY2FsbHMgZG1hX2NoYW5f
cHV0KCkgb3IKZGV2aWNlX2ZyZWVfY2hhbl9yZXNvdXJjZXMoKS4gIERlc2NyaXB0b3JzIGFyZSBv
bmx5IGZyZWVkIHdoZW4gY2xpZW50cwpyZWxlYXNlIGNoYW5uZWxzIHZpYSBkbWFfY2hhbl9wdXQo
KSwgb3IgZnJvbSBpbi1mbGlnaHQgSVJRL3Rhc2tsZXQgd29yay4KClRoZSBjaGFuZ2Ugc3RpbGwg
Zml4ZXMgdGhlIHByb2JlIGVycm9yLXBhdGggbGVhayBhbmQga2VlcHMgZnJlZV93cSBhbGl2ZQp0
aHJvdWdoIGRldnJlcyBJUlEgdGVhcmRvd24sIHNvIHRoZSBjb21taXQgbWVzc2FnZSBjb3VsZCBk
ZXNjcmliZSB0aGF0Cmluc3RlYWQgb2YgYXR0cmlidXRpbmcgZGVzY3JpcHRvciBmcmVlaW5nIHRv
CmRtYV9hc3luY19kZXZpY2VfdW5yZWdpc3RlcigpLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMzE2NTU0NS4zNDMyMDQ5LTEt
bGVlQGtlcm5lbC5vcmc/cGFydD00CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1hbWxvZ2ljCg==

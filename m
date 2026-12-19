Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3533606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 10:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UFtv7o0y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN/sdzuT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HWVeWQwI57jLbkDUAq4ApgryDtuzlYcoD4sIfxDTbf8=; b=UFtv7o0ykPes0l5lskGsDhMHF0
	xYQoWJFffcLmGQTEjIMdIGIkscB9aK2HSxqYPMn52nHn07GMnCnd3IzxvNQXVpm3hW1iaZccgqQk6
	jpyQRFkgRxwkId3s17CMHqJxrfAlZUOjZhwyPCFUBMn791S4hX/dzFtPwGEzOghyh9d3DSlNrjD6D
	NNxm0yDex6HuK15GDjGh22rG6PeymwepwomCj/4K8LypTDMzBvjkleh+NS91eMe7oadQoXqu1sqpF
	RXyj55AhC5xc8PK9GuPujS/SZWvt30fZUH2+x0zFKveAefj8GTjBH5SoOiBJ38CxFKEKkk+8k11BJ
	CL7lR04w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes9V-00000004d1n-1xLt;
	Sat, 19 Dec 2026 10:59:01 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xes9T-00000004d1d-2plW
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 10:58:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E1BCA601D1;
	Sat, 19 Dec 2026 10:58:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60B0D1F000D9;
	Sat, 19 Dec 2026 10:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677938;
	bh=QFVf9Xtj+oqQTw9PO3FcDZzIU9bxES/HFCHQLbIyzjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lN/sdzuTRVBnvxvmTlwEGXHcVqFvIJMhoJjmt/aOlRfV+yspLdxdv132KF1KopN+R
	 puZIDTzUdLMrDSpx28GVuhOHJ+YmmsoXgLfzwiS0C19WldS4r1z+jn5T0pS/sUWTms
	 iLB+TEcOGgqT4NAkZOAGpBRqCy1Az5kSZBjQVobGZycJyGDMQ6b6v+D1nyw14xFoAa
	 UK+b835Z3dY90Cq0XxCE31v/ts+KHUiN57+wCAw0Jyix6RrF2m1nRiLnuxCmbrEl1x
	 yrRSJvHlHQ5f9zbJR19/3nnkhPve7egcSfki1c3FimiKObW85E/IRypN/ctxWWyX/+
	 s/lTiQ+hMmuuQ==
Message-ID: <sashiko-outbox-279362@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
To: "Mayank Raut" <msingh2127@gmail.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-sc2-irqchip-v1-1-597cbd5e5f05@gmail.com>
References: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
 <20261219-sc2-irqchip-v1-1-597cbd5e5f05@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 10:58:57 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGFtbG9n
aWM6IHVzZSBhbWxvZ2ljLHNjMi1ncGlvLWludGMgaW5zdGVhZCBvZgogIG1lc29uLXNjMgotLQoK
Y29tbWl0IDc2Zjc1MjJmZmQ3OTk3MmUyNTUyNWM5MzQyYjZmZTNhYWFhYWJlYzUKQXV0aG9yOiBN
YXlhbmsgUmF1dCA8bXNpbmdoMjEyN0BnbWFpbC5jb20+CgpkdC1iaW5kaW5nczogaW50ZXJydXB0
LWNvbnRyb2xsZXI6IGFtbG9naWMsbWVzb24tZ3Bpby1pbnRjOiBBZGQgU0MyCgpUaGlzIGNvbW1p
dCBhZGRzIHRoZSBhbWxvZ2ljLG1lc29uLXNjMi1ncGlvLWludGMgY29tcGF0aWJsZSBzdHJpbmcg
dG8KdGhlIEFtbG9naWMgTWVzb24gR1BJTyBpbnRlcnJ1cHQgY29udHJvbGxlciBiaW5kaW5nIGZv
ciB0aGUgU0MyIChTOTA1WDQpClNvQy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2
aWNldHJlZS9iaW5kaW5ncy9pbnRlcnJ1cHQtY29udHJvbGxlci9hbWxvZ2ljLG1lc29uLWdwaW8t
aW50Yy55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2ludGVycnVwdC1j
b250cm9sbGVyL2FtbG9naWMsbWVzb24tZ3Bpby1pbnRjLnlhbWwKPiBpbmRleCBkMjY2NzE5MTNl
ODk1Li43NDRmZWQxNmJhOTI2IDEwMDY0NAo+IC0tLSBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9pbnRlcnJ1cHQtY29udHJvbGxlci9hbWxvZ2ljLG1lc29uLWdwaW8taW50Yy55
YW1sCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2ludGVycnVwdC1j
b250cm9sbGVyL2FtbG9naWMsbWVzb24tZ3Bpby1pbnRjLnlhbWwKPiBAQCAtMzUsNiArMzUsNyBA
QCBwcm9wZXJ0aWVzOgo+ICAgICAgICAgICAgICAgIC0gYW1sb2dpYyxtZXNvbi1zbTEtZ3Bpby1p
bnRjCj4gICAgICAgICAgICAgICAgLSBhbWxvZ2ljLG1lc29uLWExLWdwaW8taW50Ywo+ICAgICAg
ICAgICAgICAgIC0gYW1sb2dpYyxtZXNvbi1zNC1ncGlvLWludGMKPiArICAgICAgICAgICAgICAt
IGFtbG9naWMsbWVzb24tc2MyLWdwaW8taW50Ywo+ICAgICAgICAgICAgICAgIC0gYW1sb2dpYyxh
NC1ncGlvLWludGMKPiAgICAgICAgICAgICAgICAtIGFtbG9naWMsYTQtZ3Bpby1hby1pbnRjCj4g
ICAgICAgICAgICAgICAgLSBhbWxvZ2ljLGE1LWdwaW8taW50YwoKW1NldmVyaXR5OiBMb3ddClNo
b3VsZCB0aGlzIGNvbXBhdGlibGUgYmUgYW1sb2dpYyxzYzItZ3Bpby1pbnRjIGluc3RlYWQgb2YK
YW1sb2dpYyxtZXNvbi1zYzItZ3Bpby1pbnRjPwoKRXZlcnkgcG9zdC1TNCBTb0MgaW4gdGhpcyBz
Y2hlbWEgKGE0LCBhNSwgYTksIGMzLCBzNiwgczcsIHM3ZCwgdDcpIGFuZApvdGhlciBwb3N0LVM0
IEFtbG9naWMgYmluZGluZ3Mgb21pdCB0aGUgbGVnYWN5IG1lc29uLSBpbmZpeCwgYW5kIG5vCmlu
LXRyZWUgU0MyIGJpbmRpbmdzIHJlcXVpcmUgaXQuICBCZWNhdXNlIERUIGNvbXBhdGlibGVzIGFy
ZSBwZXJtYW5lbnQKQUJJLCB0aGlzIHJpc2tzIGEgc3BsaXQgQUJJIGlmIGxhdGVyIFNDMiBiaW5k
aW5ncyB1c2UgYW1sb2dpYyxzYzItKi4KClVubGVzcyBtZXNvbi1zYzIgaXMgYWxyZWFkeSByZXF1
aXJlZCBlbHNld2hlcmUsIG5hbWluZyBpdAphbWxvZ2ljLHNjMi1ncGlvLWludGMgaW4gYWxwaGFi
ZXRpY2FsIG9yZGVyIGJldHdlZW4gYW1sb2dpYyxzN2QtZ3Bpby1pbnRjCmFuZCBhbWxvZ2ljLHQ3
LWdwaW8taW50YyAoYWxvbmcgd2l0aCBjb21taXQgImlycWNoaXAvbWVzb24tZ3BpbzogQWRkCnN1
cHBvcnQgZm9yIEFtbG9naWMgU0MyIikgd291bGQga2VlcCB0aGUgYmluZGluZyBjb25zaXN0ZW50
LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIxOS1zYzItaXJxY2hpcC12MS0wLTU5N2NiZDVlNWYwNUBnbWFpbC5jb20/cGFydD0x
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1h
bWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

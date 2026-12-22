Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD90A60A2600
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3yvb5ZYO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHysRq8D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Eji3zi6HDbOniyBrJ4SYrnkgnglAmwMaOnm66dBQuTE=; b=3yvb5ZYOt3fn/0d0xIBPTu3DLJ
	OnjMg/RmrdXyN116xyUrSh6esFtwBUNBDwuhPm8VpP0mfq/9ZGvFYqTLp0kkI/8coEzoEJbxJuh80
	qWTV+Bc+QT8goS+8waynZDRJiFFiJz63QL55xSfTYUg4nlFEtLZLFVCXq+szIo/KZmeve0J8TM0gz
	aS1No0sREEQ/NX86xowkPDNz44FYkBMhQl+4WroUChRWj24psPuMKt0Ct7DUrvL34xVbbAtC9f9wy
	PJAH2OG3hOgUiwjKrzkrUxZ8HZCySwXroN8Sz4js7jbJuA/T2z/bD6lRnvzYMFujvsp5lvxtH8e1a
	bt/86cXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg63U-0000000BQFe-3BDJ;
	Tue, 22 Dec 2026 20:01:52 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg63S-0000000BQFV-3p4U
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:01:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 14EAC60098;
	Tue, 22 Dec 2026 20:01:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 842D81F000D9;
	Tue, 22 Dec 2026 20:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969709;
	bh=DkjFgy/umdAAZYGRNjaBaK5Papv/tmXT+07lhGr1EwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KHysRq8DlpCJGxnNI50sti+Z8UoiyJiWNB01Hw0MQiyGumRHxSuSswzucwNmiWIaJ
	 KpNYctwgIigZa9FR807lWLLwgK9QCq73XitGq9NLle4ehiTOH/c2KDNX/qp4Sj+29O
	 BR/VmxHhmkJ8P8a0WO/owpBZCZsPnSgaJBUWM5E2EVIiXA58+Tc/dJFwGJVwku4oJS
	 Ftmgz4H71/4/vZH0CGo99rgBAD3jW52SaVK2OV0cxRfoB74FuoKuRgZN+4YWfuu9gQ
	 GYqmPOhg6qIYonPILnO52/TaNZpyx7T4mRrDemxdAJAabKtdV0bqN0WSKTPByJCnWW
	 qY6xh0IteLLVQ==
Message-ID: <sashiko-outbox-284906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K
To: "David Lishchyshen" <david@daika.dev>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222195107.440675-3-david@daika.dev>
References: <20261222195107.440675-1-david@daika.dev>
 <20261222195107.440675-3-david@daika.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:01:49 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gYXJtNjQ6IGR0czogYW1s
b2dpYzogbWlzc2luZyBtbWMtcHdyc2VxIGhhcmR3YXJlIHJlc2V0IHBhdGgKICBvbiBlbW1jCi0t
Cgpjb21taXQgNDY5MDMwYTAyYmM5MjJhOGJhYzI5MzQ0OWYwMmI2MmZkYjRmMDgzNgpBdXRob3I6
IERhdmlkIExpc2hjaHlzaGVuIDxkYXZpZEBkYWlrYS5kZXY+Cgphcm02NDogZHRzOiBhbWxvZ2lj
OiBhZGQgWGlhb21pIFRWIFN0aWNrIDRLCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBpbml0aWFsIERl
dmljZSBUcmVlIGZvciB0aGUgWGlhb21pIFRWIFN0aWNrIDRLCihBbWxvZ2ljIE1lc29uIFM0IFM5
MDVZNCksIGVuYWJsaW5nIG1lbW9yeSwgZU1NQywgUFdNIHN0YXR1cyBMRUQsIFBXTSBDUFUKdm9s
dGFnZSByZWd1bGF0b3IsIFVBUlRfQiBjb25zb2xlLCBhbmQgU0FSQURDLgoKPiBkaWZmIC0tZ2l0
IGEvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLXM0LXM5MDV5NC14aWFvbWktc291
bC5kdHMgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tczQtczkwNXk0LXhpYW9t
aS1zb3VsLmR0cwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4u
YTk4YzhhYzJhODE2MQo+IC0tLSAvZGV2L251bGwKPiArKysgYi9hcmNoL2FybTY0L2Jvb3QvZHRz
L2FtbG9naWMvbWVzb24tczQtczkwNXk0LXhpYW9taS1zb3VsLmR0cwo+IEBAIC0wLDAgKzEsMTcy
IEBACgpbIC4uLiBdCgo+ICsmZW1tYyB7Cj4gKwlzdGF0dXMgPSAib2theSI7Cj4gKwlwaW5jdHJs
LTAgPSA8JmVtbWNfcGlucz4sIDwmZW1tY19kc19waW5zPjsKPiArCXBpbmN0cmwtMSA9IDwmZW1t
Y19jbGtfZ2F0ZV9waW5zPjsKPiArCXBpbmN0cmwtbmFtZXMgPSAiZGVmYXVsdCIsICJjbGstZ2F0
ZSI7Cj4gKwo+ICsJYnVzLXdpZHRoID0gPDg+Owo+ICsJY2FwLW1tYy1oaWdoc3BlZWQ7Cj4gKwlt
bWMtZGRyLTFfOHY7Cj4gKwltbWMtaHMyMDAtMV84djsKPiArCW1heC1mcmVxdWVuY3kgPSA8MjAw
MDAwMDAwPjsKPiArCW5vbi1yZW1vdmFibGU7Cj4gKwlkaXNhYmxlLXdwOwo+ICsKPiArCXZtbWMt
c3VwcGx5ID0gPCZ2ZGRhb18zdjM+Owo+ICsJdnFtbWMtc3VwcGx5ID0gPCZ2ZGRpb19hbzF2OD47
Cj4gK307CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkICZlbW1jIHJlZmVyZW5jZSBhbiBtbWMt
cHdyc2VxLWVtbWMgbm9kZT8KCm1lc29uX21tY19vcHMgZG9lcyBub3QgaW1wbGVtZW50IGNhcmRf
aHdfcmVzZXQsIHNvIF9tbWNfaHdfcmVzZXQoKSBmYWxscwpiYWNrIHRvIG1tY19wb3dlcl9jeWNs
ZSgpIGFuZCBtbWNfcHdyc2VxX3Jlc2V0KCkuICBXaXRoIGFsd2F5cy1vbiBmaXhlZApzdXBwbGll
cyBhbmQgbm8gbW1jLXB3cnNlcSwgYm90aCBhcmUgbm8tb3BzLCBhbmQgbm8gcmVzdGFydCBoYW5k
bGVyIGlzCnJlZ2lzdGVyZWQgdG8gcHVsc2UgUlNUX24gYmVmb3JlIHJlYm9vdC4KCldpdGhvdXQg
YSByZXNldCBwYXRoLCBlcnJvciByZWNvdmVyeSBjYW4gZmFpbCBhbmQgd2FybSByZWJvb3RzIGNh
biBoYW5nIGluCnRoZSBib290IFJPTSBpZiB0aGUgZU1NQyByZW1haW5zIGluIEhTMjAwIDEuOFYg
bW9kZS4gIElmIFJTVF9uIGlzIHdpcmVkIHRvCkdQSU9CXzkgYXMgb24gbWVzb24tczQtczkwNXk0
LWtoYWRhcy12aW0xcy5kdHMsIGFkZGluZyBhbiBtbWMtcHdyc2VxLWVtbWMKbm9kZSBvbiBHUElP
Ql85IGFuZCByZWZlcmVuY2luZyBpdCB2aWEgbW1jLXB3cnNlcSB3b3VsZCBwcm92aWRlIHJlc2V0
LgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNl
dC8yMDI2MTIyMjE5NTEwNy40NDA2NzUtMS1kYXZpZEBkYWlrYS5kZXY/cGFydD0yCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1h
aWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==

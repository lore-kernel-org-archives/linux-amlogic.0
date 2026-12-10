Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37FE2606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZUiNkrx4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0po7TCM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=83I3B0rdt8+PWYKe7XUK0p/Xk8Xnva2Q9FdcuBaZIM0=; b=ZUiNkrx4REHBbxzSBhA6GHWNk1
	IWukN0xXryWg6N1aWDe6ffFJbaUkEUa23nbONzxL9OxClL8TpySW4wk9xfS6ekJSpoXIV5qamOKuG
	lF/D4an8VIU/PgUSVv81g5yxUc3VqhhYK9JyDW0MxmLxTDoq9jFRGxw+mI95gXTPnuVnGYk4CTYYP
	kS6C2CQN5dYdsIk6OvVL0iCnNC0smpUziNLBrUKFXZWSwvKvRK8HXcu4Opecyl/v5jyShUoL8Uu4x
	w3xFQIz3+TLVn0WCZB2uyZ/geqR/Eq6GC2DEyFY1ugY+aQeVa02QfqZ4KfXUjiJ5HnxSNSC1DcPVC
	388HIr9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfoI-0000000FgyG-08de;
	Thu, 10 Dec 2026 15:11:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfoG-0000000FgxN-1mBW
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 15:11:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A1AD662D5A;
	Thu, 10 Dec 2026 15:11:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D38E1F00936;
	Thu, 10 Dec 2026 15:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915511;
	bh=7oigzwB7p9wgP6/ZOaHRC7MumKNR2/l1roto3aGgHTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R0po7TCMqnZvisAeHSYoad47PZrvD4FwjLJ4KvstJP9lOeOo/+WzLX6XinidcRI7V
	 rJrXwzEIhiCHRk9cMP6NodGE6SeqzxFxVSTKVGLqAVA67vit3aaK/LAlJqztlOhURw
	 C2c9FRVyKa1HgxiLJ4jpaHUWg61XkNv8frC6CYKPYZbFH5o6bdBCbWsihe8ZyDC7DE
	 f3aT8Fr06Xgdje2rhuYqk9pRepkEbWoofdogUa7CPHCissdrTDT5zhZpXaozvCU9fu
	 74fsURxRRuCvYqpulvRd/gjKSTuRttQLgdCzQYSKDmjTovxidJFu0qQA28C7rkLkCU
	 caUcTTOER8jnw==
Message-ID: <sashiko-outbox-261409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware
 node
To: "Carlo Caione" <ccaione@baylibre.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:11:50 +0000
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
Ci0tCgpjb21taXQgMzNjZGQ5YzMxOGEzODBlODVmN2RhOWY1MWExY2FjYjZiZTUyMGQyYQpBdXRo
b3I6IENhcmxvIENhaW9uZSA8Y2NhaW9uZUBiYXlsaWJyZS5jb20+Cgphcm02NDogZHRzOiBhbWxv
Z2ljOiBzNzogYWRkIHRoZSBTQ01JIGZpcm13YXJlIG5vZGUKClRoaXMgY29tbWl0IGFkZHMgdGhl
IFNDTUkgZmlybXdhcmUgbm9kZSwgaXRzIG1taW8tc3JhbSBzaGFyZWQgbWVtb3J5CnJlZ2lvbiwg
YW5kIHRoZSBTQ01JIGNsb2NrIElEIGhlYWRlciBmb3IgdGhlIEFtbG9naWMgUzcgU29DIGZhbWls
eS4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9hbWxvZ2ljLXM3
LmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy1zNy5kdHNpCj4gaW5k
ZXggNjQ0NDBkZjRmNTQyNi4uNjlkZWMzMTJlN2Q2ZSAxMDA2NDQKPiAtLS0gYS9hcmNoL2FybTY0
L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy1zNy5kdHNpCj4gKysrIGIvYXJjaC9hcm02NC9ib290
L2R0cy9hbWxvZ2ljL2FtbG9naWMtczcuZHRzaQoKWyAuLi4gXQoKPiBAQCAtMTA5LDYgKzExMCwz
NCBAQCB4dGFsOiB4dGFsLWNsayB7Cj4gIAkJI2Nsb2NrLWNlbGxzID0gPDA+Owo+ICAJfTsKPiAg
Cj4gKwlzcmFtQDUwZjYwMDAgewo+ICsJCWNvbXBhdGlibGUgPSAibW1pby1zcmFtIjsKPiArCQly
ZWcgPSA8MHgwIDB4MDUwZjYwMDAgMHgwIDB4MTAwPjsKPiArCQkjYWRkcmVzcy1jZWxscyA9IDwx
PjsKPiArCQkjc2l6ZS1jZWxscyA9IDwxPjsKPiArCQlyYW5nZXMgPSA8MCAweDAgMHgwNTBmNjAw
MCAweDEwMD47Cj4gKwo+ICsJCXNjbWlfc2htZW06IHNyYW1AMCB7Cj4gKwkJCWNvbXBhdGlibGUg
PSAiYXJtLHNjbWktc2htZW0iOwo+ICsJCQlyZWcgPSA8MHgwIDB4MTAwPjsKPiArCQl9Owo+ICsJ
fTsKCltTZXZlcml0eTogTG93XQpTaG91bGQgc3JhbUA1MGY2MDAwIHNldCBuby1tZW1vcnktd2M/
CgpUaGlzIHJlc3RzIG9uIFM3IGZpcm13YXJlIGxheW91dCBhbmQgYXJtNjQgYXJjaGl0ZWN0dXJh
bCBkZXRhaWxzIHRoYXQgY291bGQKbm90IGJlIGNvbmZpcm1lZCBmcm9tIHRoZSBrZXJuZWwgc291
cmNlOiBkb2VzIFM3IEFURiByZXN0cmljdCBhZGphY2VudAptZW1vcnkgaW4gdGhlIGVuY2xvc2lu
ZyA0IEtpQiwgMTYgS2lCLCBvciA2NCBLaUIgcGFnZSB0byBTZWN1cmUgV29ybGQsIG9yCmlzIGFu
IHVucmVmZXJlbmNlZCBQUk9UX05PUk1BTF9OQyBhbGlhcyBvZiBhIFBST1RfREVWSUNFX25HblJF
IHBhZ2UgdW5zYWZlPwoKMHgwNTBmNjAwMCBsaWVzIGluc2lkZSB0aGUgMzUgTWlCIHNlY21vbkA1
MDAwMDAwIG5vLW1hcCByZWdpb24gaW4KYW1sb2dpYy1zNy1zODA1eDMtYnAyMDEuZHRzLiAgV2l0
aG91dCBuby1tZW1vcnktd2MsIHNyYW1fcHJvYmUoKSBrZWVwcyBhClBBR0VfU0laRSBQUk9UX05P
Uk1BTF9OQyBtYXBwaW5nIHZpYSBkZXZtX2lvcmVtYXBfcmVzb3VyY2Vfd2MoKSwgd2hpbGUKc2ht
ZW1fc2V0dXBfaW9tYXAoKSBtYXBzIHRoZSBzYW1lIHBhZ2UgYXMgUFJPVF9ERVZJQ0VfbkduUkUu
CgpJZiBlaXRoZXIgYW5zd2VyIGlzIHllcywgc3BlY3VsYXRpdmUgYWNjZXNzZXMgdGhyb3VnaCB0
aGUgUFJPVF9OT1JNQUxfTkMKbWFwcGluZyBjb3VsZCB0cmlnZ2VyIFNFcnJvcnMgKGFzIGluIGNv
bW1pdCA2MTE5MmE5ZDhhNjMgKCJhcm02NDogdGVncmE6Ck1hcmsgQlBNUCBjaGFubmVscyBhcyBu
by1tZW1vcnktd2MiKSksIG9yIHRoZSB0d28gbWFwcGluZ3MgcmVtYWluIGFsaWFzZWQKZm9yIHRo
ZSBsaWZldGltZSBvZiB0aGUgZGV2aWNlLgoKQWRkaW5nIG5vLW1lbW9yeS13YyBtYWtlcyBzcmFt
X3Byb2JlKCkgdXNlIGRldm1faW9yZW1hcF9yZXNvdXJjZSgpCihQUk9UX0RFVklDRV9uR25SRSks
IG1hdGNoaW5nIHNobWVtX3NldHVwX2lvbWFwKCkgYW5kIGRpc2FsbG93aW5nCnNwZWN1bGF0aXZl
IGFjY2Vzc2VzLCB3aXRoIG5vIGVmZmVjdCBvbiBzcmFtLmMgY29uc3VtZXJzIHNpbmNlIHRoZSBl
bnRpcmUKMHgxMDAgcmVnaW9uIGlzIHJlc2VydmVkIGZvciBzY21pX3NobWVtLgoKLS0gClNhc2hp
a28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC11
cHN0cmVhbS1zNy1jbGstZHQtdjItMC0xYjY4NDBkNTkwNWRAYmF5bGlicmUuY29tP3BhcnQ9MQoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1s
b2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=

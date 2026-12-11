Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80307606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jvTgVnis;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=OIxqM9Sm;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=HMEG0KWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Date:Message-ID:MIME-Version:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0TMZlq3rFD8e7mRvMZvkXJjrsVYzXiAY43jzpLRuqgI=; b=jvTgVnis0DzR7YLa0RGTlvf5k6
	dTJqL+5tpdeOoijobhVB1lwZS4SX4Eo2l0m+yP9Ees+WNBIJBiHsMKaRulhQdgJ5Sw/B1csy85Ngk
	Y42TJQEQl41Y1pSXCL/Rj/DDK2nGPlFSlGpvXei/sjVhtV1NG6ntRrZXZfNgA+P0L4y1CZliOKAR+
	ZJuFRTwNOVKZefoou1m6ryY82ds5y6XF0yNDcG9JD/nBXs5ALvzzVmF16xntO1wNr6q6nE/86ghjw
	AF+4+QONSTkqzP9wvc6zEwIr5jQ1Pdx1hX9zwTOnkoiwEfZjT8Y4zcMVVgKoj1K+zovcnR6/qqAWM
	kZYcGc5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzE-00000000aQv-184S;
	Fri, 11 Dec 2026 11:40:28 +0000
Received: from c177-14.smtp-out.ap-northeast-2.amazonses.com ([76.223.177.14])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyzA-00000000aNn-37nC
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796989220;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=6HafGe80TBk16/N+cwGq23VGc+ErKTwqugqh6EZRgHI=;
	b=OIxqM9SmrHfFdQdO2aVIl37GhjYMt4+EjjxnaVtD42P+9a5f/6h0xlOyp68EAytF
	wRN6Nx/LwYgPQTkmj99NzPkfhqWyrIZavUV1tiT80Ev+KsocSFEqbOmVSWgIXLEHx2m
	V6A9cDQw2a6PIZqDczD3GnP7ikDL8IwpK2unFeT/Uhkvzln57PwPdZdSi00PHszNTyG
	VBI6onZK4pB6BtIs9fGcj6K/VbGYmyWMA0Rd3MmrtWXhfKmTqVAo1zlR4yu7SgYHOJM
	ACZZrc/IwKXNRUoLMmDl7y5y4D0An0cMmv7WeIluYcsJ2afsjwBYIROaMEQ0GqP9lP2
	tNg9dNXjgA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796989220;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6HafGe80TBk16/N+cwGq23VGc+ErKTwqugqh6EZRgHI=;
	b=HMEG0KWk2Gl52Hy0FFLmFwI9My08fcR8a94kFwkP61iRYNS/ekdv3FnHolBz4YDB
	I+xmVKNuCjOBuwNgLzgwVeXiDkOkyZT6m+/Lu7cp4pFFYi7r4hhbJMYMPgC+t7p9OJX
	1xLKtdzsAzRhHuxWySW4zrYmsJiWOj6dRf2duHN0=
From: Accounts Team <accounts@chinamailserve.com>
To: linux-amlogic@lists.infradead.org
Subject: =?UTF-8?Q?Your_AWS_account_is_pending_suspension=E2=80=8C=E2=80=8D?=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-ID: <010c01a264e77614-99a188c5-d26c-4540-802e-aaae6a76657c-000000@ap-northeast-2.amazonses.com>
Date: Fri, 11 Dec 2026 11:40:20 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.11-76.223.177.14
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034024_940225_4FCB8AA3 
X-CRM114-Status: UNSURE (   1.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.7 (/)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,TVD_PH_BODY_ACCOUNTS_PRE,
	URIBL_ABUSE_SURBL autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8sCgpPdXIgcmVjb3JkcyBzaG93IGFuIG91dHN0YW5kaW5nIGJhbGFuY2Ugb24geW91ciBB
V1MgYWNjb3VudC4gSWYgdGhlIGJhbGFuY2UgcmVtYWlucyB1bnBhaWQsIHRoZSBhY2NvdW50IHdp
bGwgYmUgcGxhY2VkIHVuZGVyIHN1c3BlbnNpb24gb24gMTcgRGVjZW1iZXIgMjAyNiBhbmQgYWxs
IHJ1bm5pbmcgc2VydmljZXMgd2lsbCBzdG9wLgoKVG8gYXZvaWQgaW50ZXJydXB0aW9uLCBzaWdu
IGluIHRvIHlvdXIgQVdTIGNvbnNvbGUgYW5kIHNldHRsZSB0aGUgb3V0c3RhbmRpbmcgYW1vdW50
LgoKS2luZCByZWdhcmRzLApBY2NvdW50cyBUZWFtCgpodHRwczovL3VzLWVhc3QtMi1iaWxsaW5n
LW5vdGljZS01ZjdkLnMzLnVzLWVhc3QtMi5hbWF6b25hd3MuY29tL2FjY291bnQvc3VzcGVuc2lv
bi5odG1sCuKAjOKAiwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtYW1sb2dpYwo=

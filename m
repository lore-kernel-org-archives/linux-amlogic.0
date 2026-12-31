Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199D2606A686
	for <linux-amlogic@archiver.kernel.org>; Thu, 31 Dec 2026 16:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pyUAaa//;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d740rmkt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pgOPx8LJ0ejcYr1kn58W0Os/bWPNbGmpa+DxvZz3f/w=; b=pyUAaa//FoA2A4VBuC7XS2KTDV
	Fqe/9uNQS473rndsRgPJBbuQP8nEYsMlIZXpVIVIVd3DC/z2hJwGQTiu2Mq9WUJ+924fctS2K9hFS
	73hzAoiUYY1aMof8zwybkr380cXsM5UwJGlA7jtFHaePQAx4G+hINseeDlFEWJQXZJqlvTIXJoEtw
	ea5bMHhuZ50M1KzjAIVW8lFC3hxn8WjcY8KYd60SKM3/RofH8I1fh4iLU1QXZHKFB0jVRAs+c37k5
	2muU6+QtVZjRRcLQC4Mcje0B9UBR5gbHgO599bZfw6jByuh983pdgHBCahSb654z8UrM5IDBgB9Ok
	pQq7k1XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIyE-00000000Ir2-28nc;
	Thu, 31 Dec 2026 16:25:42 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIyB-00000000IqK-2Ak3
	for linux-amlogic@lists.infradead.org;
	Thu, 31 Dec 2026 16:25:41 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4f1579078b9so4657692f8f.1
        for <linux-amlogic@lists.infradead.org>; Thu, 31 Dec 2026 08:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734337; x=1799339137; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=d740rmktiWrlf1F32VLP3caGf7YySm73rigJXjAVx5fYrBZAIBF2Um5s/hiaqdAz+2
         XMZym+1AR4wAJDNYPwHXTHcsGBMN95P92YM3qbRqFntbQsCgB983HHynJR1JoWlkr94n
         /Rwjf02x3vlOnersU2WfmyMj2A1z7wEUX1L9Wvbcb+5H/33E0UWSFRrpRXfJqPa8B3mV
         23yTx+JrOLJ4sirdpcW9PumFrKBpgcuE/dq0YnwaPwkfYWV/LJQHfOlj8zkZ5bFeqa5p
         IQIEDkP0vfYU9bHtB14WYw372GpN3LnGKV6+GbFQ1G65mahMlGY7/0f3bfMCjFEMzdNj
         lrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734337; x=1799339137;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i48CHRG70UAqkd16V348uB5FasdZzqVT9NooAgJK/iY=;
        b=r3x5MVuBk1aGJH7vo0i3rjUiM+8l87xmlBbhaT9FuUjq0mvt/ofNhV6o/K/0Y5q8ej
         F6YnoBXQGUzbxTfZzfyClfsboucsMvJZ7gIguONJhH37eMYMSnb51zEiPd0hl/nsYHbR
         6NwDq7GqwUS9oKnC6hDexF8bL1z6DnBrUjlHX0wM+p5aiHEyjffdMeHpMB9jGlqdkpfv
         xdd9qMK9ycUg3nbESWWFFksgKG4n7HNxbXxWRbFUEmNnVfGu2Pdpu90HldkeV/7KBJwa
         bJ1CBXPVCWTmJ+vnlEm3klw4DlJjmj0c6tyt8gConvzeCox9MlJF58aBHGavTcud8SCk
         KMyQ==
X-Forwarded-Encrypted: i=1; AL+hErF2NRe+PrPihpighaBJYyAlbP0fqqa1UatN04UNuUqqFyytI/SAsb8qgIPuRy4ghGyacsNgs8Jpqsp9Yosm@lists.infradead.org
X-Gm-Message-State: AB4q+uFbpPs3L39ZbuOKkGCHIclZAVksFTRApVZ42ME4/BmpWeQFKVrd
	hPUtnBn0bAIS3s7Nxa/7oObaBhWLfl7Ai70W8ETSxTsUYc8+UDikgGL8
X-Gm-Gg: AZFdTZcC1BfpxtcwuIZ2SasOy/pmPp7aUf9UUIzucP0PXwucGfISLro5Dt9yH57cOn2
	unaYRfrAq8gRTP+P8uwo1EAmRiFvVjY/W1y51wSk4+vhvAq7oiYpH36TSjb/StTNqkzcOXZhvjl
	HXPC0U8xZJ3FVKrWcqcULe8iT53ntMgpTmmWhA6qhWR/vyn07jZfeM6F07e2sMh7zm8DubQInJf
	bx7JNePtJzuSla4AWZdueu4YOoTIDlwAaZPcwUUAv+06je2WIcXckDtq/D7qYwjX1D8BlfmxHtg
	ZDJ9CHhCJnd38gImqZ1xb42wODP624RVnTC0NJ5EPawz/ybspl/Faoztlhe153oHGFC92F4tO50
	K4BOo/OKpbkB3wBe3DlCwWse96HagP5Hs39/Bxx3UcJjp3DyEoe5AU1hbXDutg+eBvjQuzlg/TO
	Q364HFPDoqhvTo+jwGP4XHPRMotQ5YHxzZuf0g3oExL43y8/yUvFvWd4tTLXHFW8oXrKLULFI3B
	Ar6FebNY2nVNYLy4Kz1FG05xQg5Uxe1dF1nm3QXZbkOriQTMT4Z1f6ZPQjAakA3xrnmZUkZqhfp
	wRfVIAKrOvI6MsrMm0qdn7nrrrxJVrNNoqe3U3jQYc/pH/+EWEVAOdq7m+uMvCwP6Slgeoq/AM1
	RJVPqfyFMrg6k6Iqu3UY=
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr439517565e9.11.1798734336931;
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:200c:fdec:fc4d:f3db])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm655819285e9.4.2026.12.31.08.25.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:25:36 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	mchehab@kernel.org,
	gregkh@linuxfoundation.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	nicolas.dufresne@collabora.com,
	doruk@0sec.ai,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sancelot88@gmail.com
Subject: [PATCH] media: meson: vdec: vp9: fix NULL dereference of prev_frame
Date: Thu, 31 Dec 2026 17:25:20 +0100
Message-ID: <20261231162520.4873-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_082539_611268_7A00D027 
X-CRM114-Status: GOOD (  15.76  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Y29kZWNfdnA5X3NldF9tcHJlZF9tdigpIHJlYWRzIHZwOS0+cHJldl9mcmFtZSB3aXRob3V0IGNo
ZWNraW5nIHRoYXQgdGhlcmUKaXMgb25lLiBJdCBpcyBOVUxMIHdoZW4gdGhlIHN0cmVhbSBzdGFy
dHMgb24gYW4gaW50ZXIgZnJhbWUsIGFzIGFmdGVyIHR3bwpzZWVrcyBpbiBhIHJvdywgb3Igd2hl
biB0aGUgbGFzdCBmcmFtZSBmb3VuZCBubyBDQVBUVVJFIGJ1ZmZlci4gVGhlIElSUQp0aHJlYWQg
dGhlbiBvb3BzZXM6CgogIGNvZGVjX3ZwOV9zeW5jX3JlZjogY291bGRuJ3QgZmluZCBWUDkgcmVm
IC0xCiAgVW5hYmxlIHRvIGhhbmRsZSBrZXJuZWwgcmVhZCBmcm9tIHVucmVhZGFibGUgbWVtb3J5
IGF0IHZpcnR1YWwgYWRkcmVzcyAwMDAwMDAwMDAwMDAwMDJjCgoweDJjIGlzIHRoZSBvZmZzZXQg
b2YgdnA5X2ZyYW1lLndpZHRoLgoKT25seSB1c2UgdGhlIHByZXZpb3VzIG1vdGlvbiB2ZWN0b3Jz
IGlmIHRoZXJlIGlzIGEgcHJldmlvdXMgZnJhbWUuIEdpdmUgdGhlCnJlYWQgcmVnaXN0ZXJzIHRo
ZSBhZGRyZXNzIG9mIHRoZSBjdXJyZW50IGJ1ZmZlciBvdGhlcndpc2UsIGFuZCBzdGlsbApwcm9n
cmFtIHRoZSB3cml0ZSByZWdpc3RlcnMuCgpUaGUgYnVnIHdhcyBmb3VuZCBieSBhIHBsYXllciBz
dHJlc3MgdGVzdCBvbiBhIFg5NiBNaW5pIChBbWxvZ2ljIFM5MDVXKS4KVGhlIGFuYWx5c2lzLCB0
aGUgcGF0Y2ggYW5kIHRoaXMgdGV4dCB3ZXJlIHdyaXR0ZW4gd2l0aCBhbiBBSSBhc3Npc3RhbnQK
KENsYXVkZSBDb2RlKS4KCkZpeGVzOiAwMGM0MzA4OGFhNjggKCJtZWRpYTogbWVzb246IHZkZWM6
IGFkZCBWUDkgZGVjb2RlciBzdXBwb3J0IikKU2lnbmVkLW9mZi1ieTogU3TDqXBoYW5lIEFOQ0VM
T1QgPHNhbmNlbG90ODhAZ21haWwuY29tPgotLS0KCk5vdGVzOgogICAgRG9ydWsgVGFuIE96dHVy
ayByZXBvcnRlZCB0aGlzIGJ1ZyBmcm9tIHN0YXRpYyBhbmFseXNpcyBpbiBKdW5lLCB0aGVuCiAg
ICBkcm9wcGVkIHRoZSBwYXRjaCBiZWNhdXNlIGl0IHNraXBwZWQgdGhlIHdyaXRlIHJlZ2lzdGVy
cy4gSXQgaGFkIG5vdCBiZWVuCiAgICB0ZXN0ZWQsIGZvciBsYWNrIG9mIGhhcmR3YXJlOgogICAg
aHR0cHM6Ly9sa21sLml1LmVkdS8yNjA2LjMvMDYzMzEuaHRtbAogICAgCiAgICBUZXN0ZWQgb24g
Ni4xMi4xMjIgd2l0aCBsb2NhbCBtZXNvbi12ZGVjIHBhdGNoZXMgKHNlZWsgZml4ZXMgYW5kIHRo
ZSBIRVZDCiAgICBjb2RlYyksIHdoZXJlIGNvZGVjX3ZwOV9zZXRfbXByZWRfbXYoKSB3YXMgdGhl
IHNhbWUgYXMgaW4gbWFpbmxpbmUuIFRoZSBvb3BzCiAgICBoYXBwZW5lZCBvbmNlIGluIGEgc3Ry
ZXNzIHJ1bi4gV2l0aCB0aGlzIHBhdGNoLCAzIG1pbiBvZiBzZWVrcyA1MCB0byAzMDAgbXMKICAg
IGFwYXJ0IGluIGEgMTA4MHAgVlA5IGZpbGUgcmVhY2hlZCB0aGUgY29uZGl0aW9uIDcgdGltZXM6
IG5vIG9vcHMsIGFuZCBwbGF5YmFjawogICAgd2VudCBvbiBlYWNoIHRpbWUuCiAgICAKICAgIE9u
IG1haW5saW5lIChmNjkwMzVjODFkNzQpLCBpdCB3YXMgb25seSBidWlsdCwgZm9yIGFybTY0IHdp
dGggVz0xIGFuZCBubwogICAgd2FybmluZy4gSXQgd2FzIG5vdCBydW4gdGhlcmUuCiAgICAKICAg
IEkgaGF2ZSB0aGUgaGFyZHdhcmUgYW5kIGNhbiB0ZXN0IG90aGVyIG1lc29uLXZkZWMgcGF0Y2hl
cy4KCiBkcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy9jb2RlY192cDkuYyB8IDI4ICsr
KysrKysrKysrKystLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTggaW5zZXJ0aW9ucygrKSwgMTAg
ZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3Zk
ZWMvY29kZWNfdnA5LmMgYi9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy9jb2RlY192
cDkuYwppbmRleCA4ZTgwZWNmODQuLmExZDM1MDhhOSAxMDA2NDQKLS0tIGEvZHJpdmVycy9zdGFn
aW5nL21lZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5LmMKKysrIGIvZHJpdmVycy9zdGFnaW5nL21l
ZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5LmMKQEAgLTk4MywxMyArOTgzLDIxIEBAIHN0YXRpYyB2
b2lkIGNvZGVjX3ZwOV9zZXRfbXByZWRfbXYoc3RydWN0IGFtdmRlY19jb3JlICpjb3JlLAogCQkJ
CSAgIHN0cnVjdCBjb2RlY192cDkgKnZwOSkKIHsKIAlpbnQgbXByZWRfbXZfcmRfZW5kX2FkZHI7
Ci0JaW50IHVzZV9wcmV2X2ZyYW1lX212cyA9IHZwOS0+cHJldl9mcmFtZS0+d2lkdGggPT0KLQkJ
CQkJdnA5LT5jdXJfZnJhbWUtPndpZHRoICYmCi0JCQkJIHZwOS0+cHJldl9mcmFtZS0+aGVpZ2h0
ID09Ci0JCQkJCXZwOS0+Y3VyX2ZyYW1lLT5oZWlnaHQgJiYKLQkJCQkgIXZwOS0+cHJldl9mcmFt
ZS0+aW50cmFfb25seSAmJgotCQkJCSB2cDktPnByZXZfZnJhbWUtPnNob3cgJiYKLQkJCQkgdnA5
LT5wcmV2X2ZyYW1lLT50eXBlICE9IEtFWV9GUkFNRTsKKwlzdHJ1Y3QgdnA5X2ZyYW1lICpwcmV2
ID0gdnA5LT5wcmV2X2ZyYW1lOworCWludCB1c2VfcHJldl9mcmFtZV9tdnMgPSBwcmV2ICYmCisJ
CQkJIHByZXYtPndpZHRoID09IHZwOS0+Y3VyX2ZyYW1lLT53aWR0aCAmJgorCQkJCSBwcmV2LT5o
ZWlnaHQgPT0gdnA5LT5jdXJfZnJhbWUtPmhlaWdodCAmJgorCQkJCSAhcHJldi0+aW50cmFfb25s
eSAmJgorCQkJCSBwcmV2LT5zaG93ICYmCisJCQkJIHByZXYtPnR5cGUgIT0gS0VZX0ZSQU1FOwor
CisJLyoKKwkgKiBObyBwcmV2aW91cyBmcmFtZSBpZiB0aGUgc3RyZWFtIHN0YXJ0cyBvbiBhbiBp
bnRlciBmcmFtZSwgb3IgaWYgdGhlCisJICogbGFzdCBvbmUgaGFkIG5vIGJ1ZmZlci4gSXRzIHZl
Y3RvcnMgYXJlIHVudXNlZCB0aGVuLCBidXQgdGhlIGhhcmR3YXJlCisJICogc3RpbGwgd2FudHMg
YSB2YWxpZCBhZGRyZXNzLgorCSAqLworCWlmICghcHJldikKKwkJcHJldiA9IHZwOS0+Y3VyX2Zy
YW1lOwogCiAJYW12ZGVjX3dyaXRlX2Rvcyhjb3JlLCBIRVZDX01QUkVEX0NUUkwzLCAweDI0MTIy
NDEyKTsKIAlhbXZkZWNfd3JpdGVfZG9zKGNvcmUsIEhFVkNfTVBSRURfQUJWX1NUQVJUX0FERFIs
CkBAIC0xMDA1LDEyICsxMDEzLDEyIEBAIHN0YXRpYyB2b2lkIGNvZGVjX3ZwOV9zZXRfbXByZWRf
bXYoc3RydWN0IGFtdmRlY19jb3JlICpjb3JlLAogCQkJIGNvZGVjX3ZwOV9nZXRfZnJhbWVfbXZf
cGFkZHIodnA5LCB2cDktPmN1cl9mcmFtZSkpOwogCiAJYW12ZGVjX3dyaXRlX2Rvcyhjb3JlLCBI
RVZDX01QUkVEX01WX1JEX1NUQVJUX0FERFIsCi0JCQkgY29kZWNfdnA5X2dldF9mcmFtZV9tdl9w
YWRkcih2cDksIHZwOS0+cHJldl9mcmFtZSkpOworCQkJIGNvZGVjX3ZwOV9nZXRfZnJhbWVfbXZf
cGFkZHIodnA5LCBwcmV2KSk7CiAJYW12ZGVjX3dyaXRlX2Rvcyhjb3JlLCBIRVZDX01QUkVEX01W
X1JQVFIsCi0JCQkgY29kZWNfdnA5X2dldF9mcmFtZV9tdl9wYWRkcih2cDksIHZwOS0+cHJldl9m
cmFtZSkpOworCQkJIGNvZGVjX3ZwOV9nZXRfZnJhbWVfbXZfcGFkZHIodnA5LCBwcmV2KSk7CiAK
IAltcHJlZF9tdl9yZF9lbmRfYWRkciA9Ci0JCQljb2RlY192cDlfZ2V0X2ZyYW1lX212X3BhZGRy
KHZwOSwgdnA5LT5wcmV2X2ZyYW1lKSArCisJCQljb2RlY192cDlfZ2V0X2ZyYW1lX212X3BhZGRy
KHZwOSwgcHJldikgKwogCQkJKHZwOS0+bGN1X3RvdGFsICogTVZfTUVNX1VOSVQpOwogCWFtdmRl
Y193cml0ZV9kb3MoY29yZSwgSEVWQ19NUFJFRF9NVl9SRF9FTkRfQUREUiwgbXByZWRfbXZfcmRf
ZW5kX2FkZHIpOwogfQoKYmFzZS1jb21taXQ6IGY2OTAzNWM4MWQ3NDM1NzQwMTUyMmI3ZTQyNzVm
YTZkN2Y0ODJhODUKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNA
bGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LWFtbG9naWMK

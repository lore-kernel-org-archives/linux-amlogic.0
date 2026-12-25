Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F142606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 25 Dec 2026 18:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yoJj/iBQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=CKqOJNWj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IfdKvswV2J95sH16KjU+6tVnEGTwsYX4hBAprRYKSp4=; b=yoJj/iBQ5RdGX/kVW072YYUvug
	gvbphMxq1Q7+gOx+Enl556Tcnl7nRy1dzBAzVWaaf4v0VYy2iSRa+EfnZnth4sbkQSjPlTSId/bVc
	4YL6LZVR5iwmn4iNwyHjRO5MOVdFYbFM6SpMjjA0Q1Si65V03EKqmJCgXarVvLD8kxd8M2SKJYpMQ
	wkXva9hjKUAM+sdQsbOYg1703Y050w+onkfIdInDsKgPn2OwjKwmbsSrtvLhzSlkYYe/2nchMF0qx
	V+rE105ooONpN2nt4qC/yZFb6W+MM/eykXfARMKaJuyJNwDU3aQb5WOmI+OTrky8wJNmBVwVtXIae
	bY1ZuFvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAFV-0000000Gfuu-289W;
	Fri, 25 Dec 2026 18:42:41 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhAFS-0000000GfuF-2NgO
	for linux-amlogic@lists.infradead.org;
	Fri, 25 Dec 2026 18:42:39 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b921bd4c31so28387567b3.2
        for <linux-amlogic@lists.infradead.org>; Fri, 25 Dec 2026 10:42:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798224157; cv=none;
        d=google.com; s=arc-20260327;
        b=egQAUGkk4cmvxcfaapxPflzRZXiSpf6sGtbyWcnP0FXdScMyeMxThzpVKsSsD7tT0N
         zqERmAvzcRTD2uJkFewCRc6CpGeUKLzqdbFlg1QUlSS7q8ZPYvRJEYH3IXEboUK9Ig5t
         bkl1frsrY0efsSu0glCLWpnSkSCadavBvjqiIDFCzVUas4jZWSuYwtyJYDO/dPXZqeXY
         1rtOunl71APKr3Tsuy/OcqyqX0Bi8hX6GfIQvbq3sCSHwlXhIrYIx9i2tcIe0bEB42Ui
         YyWiC5E+oZpC3lDr3iX28VHcVRVvPMiFC+oiTiMG0DL5IFCHwEnRzFBeujV88fLP5msp
         ZASw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4bXluD1XbwQk6YSG6WTp9awMJyMpUpGK8CNHZqQ4ipQ=;
        fh=QhRHS6AnfqK/+orefoL7OWozTV18UOjTXxYfHksxsD0=;
        b=f1vWi9sB64J7v7NQLk/3QoZByJ10XHrT3efyUvMaIrXrVhPG6u/MmrkeELTMC5iOa2
         H3jVsxs4utf4BNCgJP+QRAiukZV4ldzRqOI3egsftcWJCXasp9zBxqdwVKGAt/UwmPL6
         3oiqD5LHJEDvOISFtIiUk8nT7GjWypCQmwWHf+q/llURWrdklZ3t3YTH6WUYEA5qKAdJ
         Xm+x+W8uKvQGLSQ1LIJLNZuuv+0Ukef3N1PYSQQzg1BKbwKezfl+aekitvLnc2EFprv8
         LoVp/apF0v5RaeJtkYTRGtGVKT7NQ9Pi+w4hN09Nc6YqffPLSgFZkn93agcKitPe1bwt
         Tqjg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798224157; x=1798828957; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4bXluD1XbwQk6YSG6WTp9awMJyMpUpGK8CNHZqQ4ipQ=;
        b=CKqOJNWjJnDmebW1dZ58gRGGyj0u6KFob83CnswqQHrpRLA9Sf5wtW0QCDnRbY4jYd
         v5Zqjkl0GxOwNfQwJBzxhToUszoxwI3ER4mbqz5Bcr/gqjnRcyZauUrGVqc03eo35MuM
         6y2cdIzKaDtYox/6QLhVC/WYJUIKwhGt3r48qVd+FqRIXwNJFLxtIZ5bgpBOGuuyLLWI
         dNuhyje0bG54aBC8drbrP4wWKcKdFEjYPuAG1ffpTQm2BGj9TRIUXtpc5j3g21sKrGDW
         6HQBmRDSgpH2UUGKbmHDpZh9jB26nBrId2zGtyZUE6T+XfGHUonj1rc/YxGUhii0ibi5
         rU6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224157; x=1798828957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4bXluD1XbwQk6YSG6WTp9awMJyMpUpGK8CNHZqQ4ipQ=;
        b=eQh3CAf8J5IoENjbU8B+R9AKZ64Jf/hjOZd3gFnjJiTD7nxumnVrwtbsoRyTzJZCZN
         Gdy5iTAUer0FuSxXVOPy/MJSzsSCm7/KC5KqUCwBJ7tO/+cDTpq47U0Thz3ndNMOGAgd
         m7K7S52gpgdXZaY5DXlDq0sNIfD5oJ9SPoPqtJ1o1RKDDycJCFbvPJUF7vIZ+26iRToL
         +vT3DQ0KHf4wcZlpbhWaOKG2ga3b8IdPnpDNXCr3XlFJnUcH/qySoFDUsS6tK5m7y1Gk
         hhvxBjCHp0EL9dhLD3ZLJC3i5xrjp0dUzLzp69JWH7UHYk7j/+GQxq2iwxFgyNla8Owh
         k1aQ==
X-Forwarded-Encrypted: i=1; AL+hErHurpXCCDFuRUAHc2E9SfzeMsY8F2LwABpd/hGE5i9eFz05Dx6yr5H3NyVjQeBvpyNQNPkyARNnwOCVLoMo@lists.infradead.org
X-Gm-Message-State: AB4q+uEgVbFv9uigGmZaw+gFV6bUQH3eXLqIV+afWYc7ARsnoYLbQTqE
	eG40ghGm2RHqGn8WYfrHb8SSqd/dNyiOnia7TVs8/ykXor+zVUC9XdVf/Fa1HNAQudYPg3hX7Cm
	gtl0o5OBvwbYrJHg7UbtvWxrP7WCsNqO1Tg==
X-Gm-Gg: AZFdTZdSr5dIzm530+CfAMsERm4d/ISTXMdD4iZelz8QEPPSb9DG2y2cOxqwCl/aGhO
	WQTMMHZ+NXe1MbR4GGgg180fCHEooE+Ep9ZdU70rEauzzXh3dpLlraZvxIGyTvxIBG6KFEyDYRy
	CpyYjC+CM8XvRxGvJsqrKidJ8DMuxuQ/v0HljYRTEFw3Cx5v7F/8mUzHV8qG0conNhphORY7H44
	DsFewpX8Id8FnW+ClFrudfO9tehDTaKFzx263gTJGDYqmlxAeHYNDs91bew43IH3D7H9tTdQQyS
	cgl9GoXR72rBidgLR7VPSGNeWrnKX0TodPjQmK49sTBC/C0Ub4N6hO48kCZGrrwCv6fFcDPoPOm
	xhBEe/JoGwqGWnlUhrXlXQ9ch2Pv4BhZ7j6nM5hMJBkOjMJUpD+F38FPNX0IFzPQuQ38CUVhx3T
	wk5M2uqyRGTyvRRPM=
X-Received: by 2002:a05:690c:ec5:b0:8b9:421:793e with SMTP id
 00721157ae682-8b919217930mr41912307b3.18.1798224157030; Fri, 25 Dec 2026
 10:42:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212093203.2754918-1-haojiang@stu.pku.edu.cn> <sashiko-outbox-265340@kernel.org>
In-Reply-To: <sashiko-outbox-265340@kernel.org>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Fri, 25 Dec 2026 19:42:26 +0100
X-Gm-Features: Aa3M54rGzD9xci4s9Or-T0wRT8gWXEUpPP4uBza2F5tBGlLtzyeVLY6ItXb_w8w
Message-ID: <CAFBinCA46ojkow=c9i_hbrZFa1D5wx11wVTELCOuMohEGzdTqQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: disable the IRQ before disabling the clocks
To: sashiko-reviews@lists.linux.dev
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>, linux-amlogic@lists.infradead.org, 
	neil.armstrong@linaro.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_104238_635412_D99FBFB4 
X-CRM114-Status: UNSURE (   5.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgMTIsIDIwMjYgYXQgMTA6NTfigK9BTSA8c2FzaGlrby1ib3RAa2VybmVsLm9y
Zz4gd3JvdGU6ClsuLi5dCj4gV291bGQgc3dpdGNoaW5nIGhvc3QtPnBjbGsgdG8gZGV2bV9jbGtf
Z2V0X2VuYWJsZWQoKSBmaXggdGhlIHJvb3QgY2F1c2UKPiBtb3JlIGNsZWFubHk/ClllcywgdGhh
dCdzIHRoZSB3YXkgdG8gZ28uIFBsZWFzZSByZS1zZW5kIHVzaW5nIHRoZSBhcHByb2FjaCBzdWdn
ZXN0ZWQKYnkgU2FzaGlrby4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LWFtbG9naWMK

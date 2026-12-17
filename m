Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4E1606A32E
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 17:41:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=syRaDe+1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=dSXfWZF8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fovxSRQ1sMAImKsbKknfwVlYY29VYRtIIjEx0e8gAf4=; b=syRaDe+1PwnQvc/m992fYpc/Z6
	jQjk+8XRCZZxwDABmYStcIMYWI8OSLv1dps85Ob1xlgjW4o2ceKcSYnnMNkkMZxA2Cmbs1qWOO0Hq
	r9AxBSencpFyjXH5mkw7wqPNQrpM/nQPA4atl03IkXdL3/Jbu/xy5k8eWXAGDl6l8tEa3nV81HuP+
	iGYq3RC5NtUjJDWbK5mBnfVQeOvmCBTWy3NRG5rmAUGhqLS05G91sZjsYmP9N3QfIYpbaYg73xW01
	tYH3X53NDYfxeVLoZFaCjQh41vyoqledlo19e99BEBoxxIsgeC6TL226yU7eNWwO0JzkiYyEBeJea
	7G3Cz49Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFTN-0000000HZAj-278q;
	Thu, 17 Dec 2026 17:40:57 +0000
Received: from sender-op-o15.zoho.eu ([136.143.169.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeFTK-0000000HZ9X-3WXV;
	Thu, 17 Dec 2026 17:40:56 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797529247; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=djtqfbjf33ARtdznFHxWv4lYxmfT9YT6DSf4N8Pslcv1kZ0eRFe2UrBcw0Q1Nn7x/dJKZ575wt1JIdC+nMLLZMPW4C3Lo+w2hYILHKWlZvJnF8kaXnloI9x+jNf6Cirur1sFMj3uOWhKpyOYuxc/iX85ctrRwhQM8CCHoMozhLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797529247; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=BE3B92hria7rA9fEIEW4iZT74dmzwYUOBXdOCVjpdWw=; 
	b=g/X2DepJFFiRE4yCqKinrfE19hsior7p6VWAKFA2SlzIT6u/muYaT9EpFlqxx/079cYkuyRd/R4k5DqRwZcnQrS2aqvoMI7AWiJjZ+JqgdvPlcHk4WreGvhcH+jNcswKexCZBDQkre/MJNj1w0uJW4mwNRBn5zjCzeQtM0H1H6k=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=dSXfWZF81jlIBcoZUSH6NvLMKorirD3SF9z2UE/SuLajtdB6t2BxZm5aD8Z4xFPTanwxioMbIrTriBukikCK+9TTPUzUJb1XzgsI4SbmFH10Wo/DuXNC8KnY7XOpE/4NZlRUrLZVwAHBMGzY+adJTQMlPQd9VocNbEFACXrU1rU=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=BE3B92hria7rA9fEIEW4iZT74dmzwYUOBXdOCVjpdWw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797529244276109.49271329679175;
	Thu, 17 Dec 2026 18:40:44 +0100 (CET)
Date: Thu, 17 Dec 2026 19:40:41 +0200
From: Igor Velkov <iav@iav.lv>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Igor Velkov <iav@iav.lv>
Subject: Re: [PATCH] clk: meson: g12a: restore the CPU clocks after a firmware suspend
Message-ID: <20261217-193907-re-3507d3bf@iav.lv>
In-Reply-To: <1jtskc2ssf.fsf@starbuckisacylon.baylibre.com>
References: <20261217-b4-g12a-cpu-clk-resume-v1-1-6a48319e3514@iav.lv> <1jtskc2ssf.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_094055_016362_FFC3D0FC 
X-CRM114-Status: UNSURE (   5.48  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 09:52 +0100, Jerome Brunet wrote:
> I'll eventually get around to do it unless someone else beats me to it.
> Let me know if you'd like work on this.

Hi Jerome,

That is too big a task for me, so I'll wait for your rework.

Igor

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A74C9606A338
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 09:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EqF/QgEo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P6CsiIzydLUCByyCspcXThZISt/teJ37iacgsrnMRbY=; b=EqF/QgEo3VJVCNUec1SiWr8g0A
	ETetTVn6NYAOCbd/4LSO3xpTS2IV8Ap9PA5IHuOZ4wiGSgG+Hgd9vJlbYy7ymKfes5Xk9V0/m+bm1
	Kq+Dc6ZrxpugBfWethtgHoxp5Ry6Q371aCVo4A20xuUnjB16sFaKFeHvKo3oUrFYqryU+01SILNJh
	y/qNDRcmpbFU1mTek/7bmow1Nj2TBG10qfbQXWo0iA8XMs76puIoTH6Zbh1NG5dEt2CtRlnVJP+Ai
	Ezt4T7ZPSRGCRCDL4xAfDodwOCQ3f4WpbJynqxPQgOCDPpU1ex9BdFBiaJ63Asz96eMya4z/ms67R
	G9pRrxJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqlM-00000004VJQ-3fzs;
	Sat, 19 Dec 2026 09:30:00 +0000
Received: from mail-wm1-f50.google.com ([209.85.128.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqlJ-00000004VHR-2ysY
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 09:29:59 +0000
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so27502865e9.3
        for <linux-amlogic@lists.infradead.org>; Sat, 19 Dec 2026 01:29:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672595; x=1798277395;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhHv8qz7uJroSLSnuYLOtPF5SBHU8aUTLguBfj1qQvE=;
        b=2Ebp6io5r/UWxtrylZ/+l1jR3SUE5JYJy6nio2VuZMlvEsUpru4OQ/2jfOTys7YUwD
         xC2h4mBDep4+CldNTyjcRIARHDzWHQlcIqoOVOruxnUvMIxy9zOwaWwzJ9nXV1Y8FAvU
         XJMqsgbJxNlYkSnSSKOy7EatopfldkFARoOkBNJrw/SMS+6Zlo248nqktplIHeo9cJjq
         t8pBIPVQEsd9LYogDE7LebP/moUuAdzXuotjBvxB9lHmgkrnGhSW81oqn5cVNORg+fY+
         0TjgoOV5VrtryUtWPOMYiFVv3yplhgKtmy3uMSY8SC6xHMroF7JhBIUV99kNMkuH4f16
         Et7A==
X-Forwarded-Encrypted: i=1; AL+hErGlVnZCFe7RVgZWEhqrrJXZyamER+CI0tGIYxwUvO1m+ggmHo0HB0sYUsSNIhlTgSZpOl0vQdR3HLS0nvEO@lists.infradead.org
X-Gm-Message-State: AB4q+uHqurlHhf3UrJgCk9hE5MmxDzuAM6q46IpHmEc9HunM/hztKQt7
	r+PR7X57EAVhml2wi4sqP2fUPndMAUuh8c1NnnV8FJyYXciEwDe5Ac8A
X-Gm-Gg: AZFdTZe2J/L/GSroQBg5wjglQTGkgdRTh6ONMy2EG/x1pA4QjnkyCCxUSTO/NykkNWr
	VmKsc4jUE/40UMgt0zP7t/EwMEGLZhtily/vLB2bIsGRJMj+ItXQZg0ksNNRcjtLxNBPMABLHmD
	wf9DlmZPHNHYkunwNzniDu6gRru1SO4oyz2UPvYlMe6iDdLdl0gF7GsbuEjAVHIUZKjFRnRCx5z
	9JYjyCQkSCj22zSM88tpdpEEk2dXy3pwOJ/gz2IP5qJlt4eYvaerRX1sBBJsQM8W+uHo6+s/AJP
	NrIrWJmDHEKOH/T8IvqhE8ok4oIkzmc1bCiNGE3169WshqRY9crkdYStu7oM2fv0+DvPE80HVPp
	LqlF7XIYmuYIZtHibt9bFZWXfP3qa2yMr0XTiNf8BhVN5cz+8tGa1kn77w3XRX9QAy7e2utZ4to
	fuJqPcnU/Y1beYuFONJwQ+YE2xzYRQnivRpYkxbnwdK8QqGUjeEtHp92pmLtsBhvauBvFZu71wc
	SkezPcMVTmCiKzSwJiQ7dANWHpQbIqnYyt6DxlMvz11OHkTQqME6O170Dk0tmO3HcDhArj8G2Xq
	rX7/KP3a3fF/9T/ygiVyege1h+gYnPHOjvZVZoz6JO3cY0ZDDMmANQzACwB5eAFPEnFeXTW2gNT
	CU6N9KjrMfQuJcWfHgv/zU4PA+eZNzAUUFYS7U0wjMwtLbw==
X-Received: by 2002:a05:600c:c173:b0:4bd:7f34:689d with SMTP id 5b1f17b1804b1-4bdb28ce614mr13374545e9.25.1797672594582;
        Sat, 19 Dec 2026 01:29:54 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm48135655e9.4.2026.12.19.01.29.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:29:53 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v3 01/11] clk: meson: g12a: fix hdmi_pll_dco fractional width
Date: Sat, 19 Dec 2026 09:29:50 +0000
Message-ID: <20261219092950.916116-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr> <20261217-aml_pll_clock-v3-1-a4a73d5a8d9a@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_012957_755971_016BCF26 
X-CRM114-Status: UNSURE (   5.58  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 17/12/26 19:23, Ronald Claveau wrote:
> Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Tested on a Khadas VIM3 (G12B), HDMI at 1920x1080@60 (pixel clock
154.190 MHz).

Without this patch (Armbian 6.18.65 kernel), clk_summary shows
hdmi_pll_dco at 3095599732 Hz and cts_encp at 154779987 Hz, but the
clock measurer reads encp at 154.19 MHz. With this patch, clk_summary
shows hdmi_pll_dco at 3083799866 Hz and cts_encp at 154189994 Hz,
which matches the mode and the measurer.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

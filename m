Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4507B606A322
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 09:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GP3BIvfw;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=e3dowrym
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JQ8+XhInTNLuTrC2PWC49izrhhLnEDKHgDW+603rcRY=; b=GP3BIvfw6wxqh6Kp4mD464sDlS
	XfeFYsQFUI2P884I/fsagcFlPvWRkeBps7J4C0KrV1piq/WzN/dpxSk6gy+xRdFsRu59xyrAtuzm8
	myw/ErgukBu/nQILNnxi839Kvn1tREkz1JxLDaPH9h2yDpWZfvQBpMCTsvrGwx9A3nm+cDnc/GYNy
	g30Cc9iJUbjKlj8fj4zQ1hULmvqxuO4s93roKZk5CnvVMnptgTPUhsFMMjE038m++iLsBqJtgFg/u
	Lx/6bhU5mABsx3OlSXYZKDpdujRM3zg6OUXdTVhKry7P6v7zXkCzy6Lj0T3ZLGkXY1+BO5xXsK/ir
	ri+oEboQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOa5-0000000A02U-0Zsh;
	Tue, 15 Dec 2026 09:12:21 +0000
Received: from mail-koreacentralazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c40f::6] helo=SEYPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdOZp-00000009zrp-0qxw
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 09:12:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FfopUQtz2YjU0cGJy5ULZ7JjdAFbqpu0IvKG6mWlB2csBTYngKO8RRGT2yO3eDxQhvKX2Lulj3nqfl20+kQv/IMFjwm0e8RoYJyIecWe/WdEowpbr+k5GvjTQpWR9dvobVA1USgXDOm4hW3Rt+ChiwtaOodpWB8/0ECeq6KqEr34RjiaplnblGTPbp+uqLXvtPT6tC+jtGwG1zO15jYHOfOz3yc9J6t5c180mlyp86y1HmNWrqvDsla2MuWLCeYQayguR4TVbdJmUNCyivJrs9AbKMvtJpQCPIFU7PZaqlT16aLtXHh3ulugrHI8nSm3HYbc/5/d+OCcdxZlsHw52w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S6GscqwBvHfAajzXJdtPQNf5A3AMTx5gzKLETUcbkuA=;
 b=SFn1F/7i7KPPGb+rh5c/8YhNjPIxQ3S7Towhu77pI+I9LNP2ZfowtEFnrNG0sVu6m/pwlJJXqbT9VRWV2G02qzRtfePa5rl7Egfpyjt/WgPiv2FBhoiXJ8Wlhxug60eDfF6QkOP+cMRjgbpWrjJ8Mq6AbJJcsaeQJjf1mRWhg/b3qJqm/PJrcC8wWRG9mtioVu0LapJO6lUuGFUJbTMAc6u1jzyh6OkXsa18fT7mJ4EK0lApf2GfNQYrqJhC7w3UP7wl0GxV5AscqWY5Uzq3Kp6iKN3yPGMVNCLyeR9s4A5EFNtLdoXOhsEYzZJXn3aKz8Yv8Xd7X30rGmC87pSomg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=S6GscqwBvHfAajzXJdtPQNf5A3AMTx5gzKLETUcbkuA=;
 b=e3dowrymd+yzjzOogsbdmM14PvQtGt3OQ6hUVe4LBPWWVJZwrhBHZOhkPMv5Z0BZIHGvoA+LgNseet7r7j1cYBNzYub26Y/loPr9QdWbmSABjUm3uVDjBLX1brKyDNdAq5CqM/+RMw6CzMKzY9fD3wbDobbpdUnXNkLN6kRpTCwiHZoMdGVfKk9yOg8VKwTDhyJ+/t3ZZPLpEt4I38/sMGD6T1KDlVd8IXiLhgIki05rZ1AiOvthBGdj0bi16sRvJhvcbYcvxGG272Nm3UsELwqLsdPR1Btk9oFzKrOGz6ISLlpFARHyT7bhiXkNd9dZU2fv44GjKCcDl5TGcjBeQQ==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by SETPR03MB10538.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 09:11:57 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 09:11:56 +0000
Message-ID: <9e545f4e-6424-40a6-83e6-528051a161cd@amlogic.com>
Date: Tue, 15 Dec 2026 17:11:55 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFT v4 10/14] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 neil.armstrong@linaro.org
References: <20261210-meson_refactor_n-v4-0-c9c808b4a7ad@amlogic.com>
 <20261210-meson_refactor_n-v4-10-c9c808b4a7ad@amlogic.com>
 <sashiko-outbox-260953@kernel.org>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <sashiko-outbox-260953@kernel.org>
X-ClientProxiedBy: SG2PR01CA0188.apcprd01.prod.exchangelabs.com
 (2603:1096:4:189::10) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|SETPR03MB10538:EE_
X-MS-PublicTrafficType: Email
client-request-id: b049b638-8fa2-4752-80bd-b233a3d57618
request-id: 1fa37fa6-24f0-4fb8-a94e-08df5a8b77c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|4143699003|11063799006|261021123027099003|261026140227099003|261026121527099003|261022105027099003|18002099003|22082099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6jbmE6lJmPREUFyYTUAr2YwZN9Y/ZMSk6ZpnyMNrCWD979siHD5mQ69vkYkmejN7GlOCC89Qgb9jUohTssO+4Fc3ADs03kohlreWEq6EEcWSZocTaUDmfRjeyqw7QBsjpBuTvYGQi99qwDnnpW9mRrP5ttbXp9AsU6AUY92ZJW3TBaQ++xOnBOgK77u/TZjyfpyaTAGBUR0YLTMA4GHGkzkQs3f96VYEbrkHSg0k2Qa5nyTtj6eUaZ5gb4vDXZcE37PTglzPjqS5VkppUizu/doiMNd/pMGXPE5nvbirjTZJOCtiv72kY2IjniRGsvxLU7YSh8sb6NQN+SIxm/rS7OyWR9ilARMWFIZ8iYD7m4Huxz/aeMGGzb1BfsVb9kLwFse913Ec9l6vFt3+xgtJSRfDDNG1bY1CIHJ+3QpNVRDHeTKc+3O/KCU81PTXFNPBICcCvH8qfLToAZcotQXB04wNbMIwkK/pnFYwE7jRbwL7AKP3FTJVQuFx9tfBkaxTyO9YkuInEk6fL1veBBGaa+BO61e7N8Vl5bIFTPm/GTTu64N6bxtxZFMkmboe1USj9uXTxlbOvn/DtBTr59etv0jFm5rhlwF5WKfJE6UB8+4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(4143699003)(11063799006)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(18002099003)(22082099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261009223027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SExONDYwNGVDc3RkeTdJZmZDcmYzVWxSWDRUL0V0ZzJCV3RPRGdyRmY2SW5z?=
 =?utf-8?B?R0JwR2Y3TjlSSmJuMmwzTEdBaTdsekM1WGtYZndtNGJ2c3pRY09yT2FsL2h4?=
 =?utf-8?B?UzcwRlZNOUNYUDYyTXRxR2dRd2ViUHAzbnlraVIrOE5SQjg0dE1wL29uYVlr?=
 =?utf-8?B?UEhjb1FFbmJpTk9JNDZqc21DdDhBM2NDeGhTSElxYzhNM2E4MjlvUnBJNjFK?=
 =?utf-8?B?VzJHRFlGMkwva3FBSDVITVA3d2FydmVhMEVza0RnaU93eCtqeVVZRVpJWW9u?=
 =?utf-8?B?a05wT0xHU0RzK0pDNG8ySjU2RDc2VHVCMUFhNXphaHFIalQvK3RNWE0wajAv?=
 =?utf-8?B?MXcxWHo2UEx3VjFVU284YXE1Y2NPOTN1cXpCMTYwaC9DMUpidXk3a0I3T1hs?=
 =?utf-8?B?WldYSjhCOU1yT283aWRBZkhYRjlla2pMOGh6RUFWSkxpK3ZNQmt1LzUxUDdW?=
 =?utf-8?B?K2hja0V6Sis3QlczMTI3aHJLTVRRNTNJL0duTFJpVGVkSkZlbWNubkhDcmtk?=
 =?utf-8?B?QWZXNEdOaTJsMG5RbDI3NFhENE5VcG44ZUFmWHd5Z3hQOXNPS0c2TVZnS0t3?=
 =?utf-8?B?bkx4MkFmR3NremNLcWt0NktLbGhSTWJ1RHVBMmk3MlJHQkZCMzN1bFNBWGV1?=
 =?utf-8?B?eHREbktkLzRCZVRQVFZDamloTzMwNjZRQ1BkVzgxV3BLdXRzMUh0TnNta3Vp?=
 =?utf-8?B?dzRsUGR5MTV1S05IOVZTOE9JOUpieGFQSGVmM3Z1RGIrNHlEd0FUUTRSaXhZ?=
 =?utf-8?B?WVNPclQzOUZXVHpJcjI0ZmhJYnhRTHZheDJIYnRVZDllSkN1YlJJUGNEWFAy?=
 =?utf-8?B?c1FoMHRiSjQ3Z2lJSXk3UzdiWW92alFwb2M4ZnRlZDVEYW5takNtYlF4S3Na?=
 =?utf-8?B?MTBHV0Ixc0hsRGtZUWFWcE42b2pZcU1oQURNYXJ6bmczMEFIZ01DKy9mYmdE?=
 =?utf-8?B?MlFYei9sMC91azFSNkxnZzBYbnpCMG5RNUczblJhMFNiMFJSdXdiMVpFTms2?=
 =?utf-8?B?ckhqSk5yQm1pbFVucHBqa0s5Ryt3UUgvZXhWSzYyb3RkeUJVa2NuQVZaM04v?=
 =?utf-8?B?QWIvZzg5RW5STDdHOG5xaCtVTUtuOTVkQ013N2tyUXlFZG9iRmgvSUxMNENF?=
 =?utf-8?B?bExyQjl6cGxMK3cyWitOdzhtWVZVblVpR0tLU0doV1FSUU1qVTlYWTFEeU9o?=
 =?utf-8?B?Z0dVa0EzWFROMWhYYUI3Q2NIc2tpd1Q0eHh6MDlMTEFCbm1TR0Y0Y0xIVlBt?=
 =?utf-8?B?SGc5UkdlN1FBK1U4cTIycHpWd1d1WllTY1hPQmlqUDZCRU8vV2pMSHE4WWpj?=
 =?utf-8?B?NjU2cHFOWUE1SlZRakYxZzBRTWQwbUxtUlVjRDh5N0g3NUhMWURkVUFhRUpG?=
 =?utf-8?B?bmJBd2lESEJwcTR3cHpKVjU5L0FlZjYra0tuWUZJZlh4d0lEZEVCUEVnZ2Rp?=
 =?utf-8?B?Q0pzTmNOazF3LzIrRWpkcVRGSkZhWmpOcVBZVWlSSXNnTXZHSENCYjdoNlpQ?=
 =?utf-8?B?cHdwNlZqaWNTV1pXOC93Wmt0QXRGVCsxUXNYY1VHd3B4RXJWVFUzSENLdEgv?=
 =?utf-8?B?TlhkSHRkUTVDak1McWlxVnpPNjFZSHcxTkdIaE1JTU1aQks2YWxEakhKRFlx?=
 =?utf-8?B?ZWNPMlJ5dnhrT0dQOWVxMDVBQ01aN3dOVzBPR2VyRDJSVDFhS2NqVm5Yb25T?=
 =?utf-8?B?QU55M3Fmek1wMnQ1TTd4UjhBMjgwTDlwb25VUXN2bUlqQ2ZrcDlob1AyOWJn?=
 =?utf-8?B?V1JST0ZpTTRNU0MwcndTU3NkSHBXUnJld1Q5cGhuUHdQQy9YRmI2aEx1Q05I?=
 =?utf-8?B?YVFKQTlFRTUveFpCWFlYb0VPemxyTVZsa2lld0xLUGFLaG40Q01HTEEvb1o4?=
 =?utf-8?B?UzFLT2dESVV2S0lLZloxTjJRQm9sS0s5bW5ROThwVkxYeG95VUhCZVlhQnNX?=
 =?utf-8?B?MnlncEdsU1QyTXNmekNFeWxpTWpTUE1CZ1h2YlVXV3E0QVZlc3RFc0FCdmo5?=
 =?utf-8?B?d1Fwa0tSMEZJM1hlaTh5c1lOVUJJcHVzMmloRHc2YVB3LzFORWlwd0kzSDZO?=
 =?utf-8?B?Y1IxRnI2bjdOemhnUnpGMHVLMElsbWFoS3Z2MWlNSHNxbk1NS3phUDhTbitT?=
 =?utf-8?B?T3hEOEkvd1FTNWZsUDArZjVaRC9hREJSNEw0MnpIYkkwMEFGd0hSajBBVjhl?=
 =?utf-8?B?RUp5WXVWc2xMWCtkZVJkZlg3TldFS1VGL01hMWNWMHR0YWFNMUZFZ09IUVNU?=
 =?utf-8?B?NmgyTHc4NXBUR2xpdmhNRWh4SlEvbEJGeHhnZjl4c3RXWDVhd1Vxd3Awcjha?=
 =?utf-8?B?SytoY0FMZjN0cGhoTkQrdldPYktWa1J5Z2pzZDdDdVdCSWIxNDkrZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fa37fa6-24f0-4fb8-a94e-08df5a8b77c7
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 09:11:56.7531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 57wKpUWYSaC2MPn/t1B3XVvDH1fxI3VYy18A0NpZHq+R5t+oKe3plHiGTCP+VqzWVm5G3ltbG+YetRiXK1yYag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SETPR03MB10538
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_011205_287539_0A53DD7A 
X-CRM114-Status: GOOD (  15.20  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDEyLzEwLzIwMjYgNzo1MyBQTSwgc2FzaGlrby1ib3RAa2VybmVsLm9yZyB3cm90ZToKPiBU
aGFuayB5b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAx
IHBvdGVudGlhbAo+IGlzc3VlIHRvIGNvbnNpZGVyOgo+IC0gW01lZGl1bV0gY2xrOiBtZXNvbjog
bWVzb244Yjogc2luZ2xlLWVudHJ5IHByZWRpdiB0YWJsZXMgcmVwb3J0IDAgSHoKPiAgICBmb3Ig
dmFsaWQgTgo+IC0tCj4KPiBjb21taXQgN2IzN2I3NTBhOGE3MDA3OTEwN2UxNTczMDY2MDM4YmVj
NzE2Y2Q2NAo+IEF1dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2ljLmNvbT4KPgo+IGNsazog
bWVzb246IG1lc29uODogTW9kZWwgdGhlIFBMTCBwcmUtZGl2aWRlciBhcyBhIGRpdmlkZXIgY2xv
Y2sKPgo+IFRoaXMgY29tbWl0IHJlcGxhY2VzIHRoZSBlbWJlZGRlZCBuIHByZS1kaXZpZGVyIHBh
cmFtZXRlciBpbiB0aGUgTWVzb244LAo+IE1lc29uOGIsIGFuZCBNZXNvbjhtMiBQTEwgRENPIGNs
b2NrcyB3aXRoIHNlcGFyYXRlIGRpdmlkZXIgY2xvY2tzIHdpcmVkCj4gYXMgdGhlaXIgcGFyZW50
cywgYW5kIHVwZGF0ZXMgdGhlIEdQIFBMTCBwYXJhbWV0ZXIgdGFibGUgYWNjb3JkaW5nbHkuCj4K
Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvY2xrL21lc29uL21lc29uOGIuYyBiL2RyaXZlcnMvY2xr
L21lc29uL21lc29uOGIuYwo+PiBpbmRleCBiYzAyOWM2YWI2MjJkLi40MTkxOWU5NTBhMGJjIDEw
MDY0NAo+PiAtLS0gYS9kcml2ZXJzL2Nsay9tZXNvbi9tZXNvbjhiLmMKPj4gKysrIGIvZHJpdmVy
cy9jbGsvbWVzb24vbWVzb244Yi5jCj4gWyAuLi4gXQo+Cj4+IEBAIC0xODUsMTcgKzIwMSw0MiBA
QCBzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgbWVzb244Yl9maXhlZF9wbGwgPSB7Cj4+ICAgICAg
ICB9LAo+PiAgIH07Cj4+Cj4+ICsvKiBGb3JjZSB0aGUgcHJlLWRpdmlkZXIgYXQgMSB0byBtaW5p
bWl6ZSBQTEwgaml0dGVyICovCj4+ICtzdGF0aWMgY29uc3Qgc3RydWN0IGNsa19kaXZfdGFibGUg
bWVzb244Yl9wbGxfcHJlZGl2X2Rpdl90YWJsZVtdID0gewo+PiArICAgICB7IC52YWwgPSAxLCAu
ZGl2ID0gMSB9LAo+PiArICAgICB7IC8qIHNlbnRpbmVsICovIH0KPj4gK307Cj4+ICsKPj4gK3N0
YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBtZXNvbjhiX2hkbWlfcHJlZGl2ID0gewo+PiArICAgICAu
ZGF0YSA9ICYoc3RydWN0IGNsa19yZWdtYXBfZGl2X2RhdGEpewo+PiArICAgICAgICAgICAgIC5v
ZmZzZXQgPSBISElfVklEX1BMTF9DTlRMLAo+PiArICAgICAgICAgICAgIC5zaGlmdCAgPSAxMCwK
Pj4gKyAgICAgICAgICAgICAud2lkdGggID0gNSwKPj4gKyAgICAgICAgICAgICAudGFibGUgID0g
bWVzb244Yl9wbGxfcHJlZGl2X2Rpdl90YWJsZSwKPj4gKyAgICAgICAgICAgICAuZmxhZ3MgID0g
Q0xLX0RJVklERVJfSU5WQUxJRF9aRVJPLAo+PiArICAgICB9LAo+IFtTZXZlcml0eTogTWVkaXVt
XQo+IENhbiB0aGlzIHNpbmdsZS1lbnRyeSBkaXZpZGVyIHRhYmxlIGNvbWJpbmVkIHdpdGggQ0xL
X0RJVklERVJfSU5WQUxJRF9aRVJPCj4gY2F1c2UgZGl2aWRlcl9yZWNhbGNfcmF0ZSgpIHRvIHJl
cG9ydCAwIEh6IGZvciB2YWxpZCBib290LXRpbWUgcHJlLWRpdmlkZXIKPiBzZXR0aW5ncz8KPgo+
IFByZXZpb3VzbHksIG1lc29uX2Nsa19wbGxfcmVjYWxjX3JhdGUoKSBkaXZpZGVkIGJ5IGFueSBu
b24temVybyA1LWJpdCBuCj4gdmFsdWUgKDEuLjMxKS4gIFdpdGggYSB0YWJsZS1iYWNrZWQgZGl2
aWRlciwgX2dldF90YWJsZV9kaXYoKSByZXR1cm5zIDAKPiBmb3IgYW55IHJlZ2lzdGVyIHZhbHVl
IG5vdCBpbiB0aGUgdGFibGUsIHdoaWNoIGRpdmlkZXJfcmVjYWxjX3JhdGUoKQo+IGNvbnZlcnRz
IHRvIDAgSHogd2hlbiBDTEtfRElWSURFUl9JTlZBTElEX1pFUk8gaXMgc2V0Lgo+Cj4gSWYgdGhl
IGJvb3Rsb2FkZXIgbGVhdmVzIEhETUkgUExMLCBTWVMgUExMIChtZXNvbjhiX3N5c19wcmVkaXYp
LCBvciBHUCBQTEwKPiAobWVzb244bTJfZ3BfcHJlZGl2IHdpdGggbWVzb244Yl9ncF9wcmVkaXZf
ZGl2X3RhYmxlKSB1c2luZyBhbnkgb3RoZXIKPiB2YWxpZCBwcmUtZGl2aWRlciB2YWx1ZSwgdGhl
IHByZS1kaXZpZGVyLCBQTEwsIGFuZCBkb3duc3RyZWFtIGNsb2NrcyB3aWxsCj4gcmVwb3J0IDAg
SHogdW50aWwgcmVwcm9ncmFtbWVkLgoKClRoZSBib290bG9hZGVyIGFuZCB0aGUga2VybmVsIHBs
bCBmb2xsb3cgdGhlIHNhbWUgcnVsZTogdGhlIHZhbGlkIHZhbHVlIApmb3IgTiBpcwoKZml4ZWQg
YXQgMS4KCkFuZCBtZXNvbjhiIGdwIE4gaXMgZml4ZWQgYXQgMyBub3cuCgpUaGUgaGFyZHdhcmUg
cmVxdWlyZW1lbnQgTiBpcyBhIGZpeGVkIHZhbHVlLgoKU28gdGhlIGJvb3Rsb2FkZXIgd2lsbCBu
b3QgdXNlIG90aGVyIHZhbHVlLgoKPiAtLQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8v
c2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMC1tZXNvbl9yZWZhY3Rvcl9uLXY0LTAtYzlj
ODA4YjRhN2FkQGFtbG9naWMuY29tP3BhcnQ9MTAKCi0tCgpKaWFuCgoKX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxp
c3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
